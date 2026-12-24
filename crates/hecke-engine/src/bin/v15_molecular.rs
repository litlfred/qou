// v15_molecular: Molecular binding via per-irrep Garside on full tower.
//
// Combines two atoms A and B with bond crossings between them.
// The molecular braid lives in H_n(q) where n = n_A + n_B.
//
// For H₂: n = 2 (1 proton + 1 proton, each 1 strand as nucleons).
// But with electrons: n = 4 (2 protons + 2 electrons).
//
// The computation:
//   1. Build molecular ordering: [A nucleons, A electrons, B nucleons, B electrons]
//   2. Garside staircase for the full molecular ordering
//   3. Insert bond crossings (inverse trefoil etc.) at the boundary
//   4. Per-irrep trace → Wedderburn sum → Φ₁
//
// Usage:
//   hecke-molecular ATOM_A ATOM_B [--bond BRAID] [--scan]

#[cfg(feature = "mpfr")]
mod imp {
    use qou_constants::{codata, CodataValue};
    use rug::ops::Pow;
    use rug::Float;
    use std::collections::HashMap;
    use std::time::Instant;

    const PREC: u32 = 192;

    fn fi(v: i64) -> Float {
        Float::with_val(PREC, v)
    }

    fn fparse(s: &str) -> Float {
        Float::with_val(PREC, Float::parse(s).expect("valid decimal string"))
    }

    fn fstr(v: &Float, digits: usize) -> String {
        v.to_string_radix(10, Some(digits))
    }

    fn fpowi(base: &Float, k: i32) -> Float {
        Float::with_val(PREC, base.pow(k))
    }

    fn codata_mpfr(v: &CodataValue) -> Float {
        fparse(v.value)
    }

    fn vol_figure_eight() -> Float {
        qou_constants::q0::compute_vol_figure_eight(PREC)
    }

    fn compute_q0() -> Float {
        let ratio = codata_mpfr(&codata::MMU_OVER_ME);
        let hbar_q = Float::with_val(PREC, vol_figure_eight() / ratio).sqrt();
        Float::with_val(PREC, fi(1) / (fi(1) - hbar_q))
    }

    // ════════════════════════════════════════════════════════════════
    // Young tableaux (same as v14_irrep)
    // ════════════════════════════════════════════════════════════════

    fn generate_syt(a: usize, b: usize) -> Vec<Vec<bool>> {
        let n = a + b;
        let mut result = Vec::new();
        let mut current = Vec::with_capacity(n);
        fn recurse(
            current: &mut Vec<bool>,
            a: usize,
            b: usize,
            r1: usize,
            r2: usize,
            result: &mut Vec<Vec<bool>>,
        ) {
            let n = a + b;
            if current.len() == n {
                result.push(current.clone());
                return;
            }
            if r1 < a {
                current.push(true);
                recurse(current, a, b, r1 + 1, r2, result);
                current.pop();
            }
            if r2 < b && r2 < r1 {
                current.push(false);
                recurse(current, a, b, r1, r2 + 1, result);
                current.pop();
            }
        }
        recurse(&mut current, a, b, 0, 0, &mut result);
        result
    }

    fn syt_content(tab: &[bool], v: usize) -> i32 {
        let mut r1 = 0;
        let mut r2 = 0;
        for &in_r1 in tab.iter().take(v) {
            if in_r1 {
                r1 += 1;
            } else {
                r2 += 1;
            }
        }
        if tab[v - 1] {
            (r1 - 1) as i32
        } else {
            (r2 - 1) as i32 - 1
        }
    }

    fn syt_swap(tab: &[bool], k: usize) -> Option<Vec<bool>> {
        if tab[k - 1] == tab[k] {
            return None;
        }
        let mut new_tab = tab.to_vec();
        new_tab[k - 1] = tab[k];
        new_tab[k] = tab[k - 1];
        let mut r1 = 0i32;
        let mut r2 = 0i32;
        for &in_row1 in &new_tab {
            if in_row1 {
                r1 += 1;
            } else {
                r2 += 1;
            }
            if r2 > r1 {
                return None;
            }
        }
        Some(new_tab)
    }

    fn seminormal_entry(tab: &[bool], gen_k: usize, q: &Float) -> (Float, Option<Float>) {
        let k = gen_k + 1;
        let qi = Float::with_val(PREC, fi(1) / q);
        let ha = Float::with_val(PREC, q - &qi);
        let d = syt_content(tab, k + 1) - syt_content(tab, k);
        if d == 0 {
            panic!("d=0 at gen_k={}", gen_k);
        }
        if d == 1 {
            (q.clone(), None)
        } else if d == -1 {
            (Float::with_val(PREC, -&qi), None)
        } else {
            let qd = fpowi(q, d);
            let qdi = fpowi(q, -d);
            let diag = Float::with_val(PREC, &ha / (qd - qdi));
            let rad = Float::with_val(PREC, fi(1) - Float::with_val(PREC, &diag * &diag));
            let off = if rad > 0 { rad.sqrt() } else { fi(0) };
            (diag, Some(off))
        }
    }

    // ════════════════════════════════════════════════════════════════
    // Crossing application (from v14)
    // ════════════════════════════════════════════════════════════════

    fn apply_crossing_to_vec(
        vec: &mut [Float],
        tabs: &[Vec<bool>],
        tab_idx: &HashMap<Vec<bool>, usize>,
        sweep: usize,
        d_coeff: &Float,
        q: &Float,
    ) {
        let dim = vec.len();
        let mut processed = vec![false; dim];
        for j in 0..dim {
            if processed[j] {
                continue;
            }
            let (diag_j, off_j) = seminormal_entry(&tabs[j], sweep, q);
            let dj = Float::with_val(PREC, &diag_j + d_coeff);
            if let Some(off_val) = off_j {
                if let Some(swapped) = syt_swap(&tabs[j], sweep + 1) {
                    if let Some(&j2) = tab_idx.get(&swapped) {
                        if !processed[j2] {
                            let (diag_j2, off_j2) = seminormal_entry(&tabs[j2], sweep, q);
                            let dj2 = Float::with_val(PREC, &diag_j2 + d_coeff);
                            let off_val_j2 = off_j2.unwrap_or_else(|| fi(0));
                            let vj = vec[j].clone();
                            let vj2 = vec[j2].clone();
                            vec[j] = Float::with_val(PREC, &vj * &dj)
                                + Float::with_val(PREC, &vj2 * &off_val_j2);
                            vec[j2] = Float::with_val(PREC, &vj * &off_val)
                                + Float::with_val(PREC, &vj2 * &dj2);
                            processed[j] = true;
                            processed[j2] = true;
                            continue;
                        }
                    }
                }
            }
            if !processed[j] {
                vec[j] *= &dj;
                processed[j] = true;
            }
        }
    }

    // ════════════════════════════════════════════════════════════════
    // Molecular computation
    // ════════════════════════════════════════════════════════════════

    /// Build molecular strand ordering.
    /// Each atom contributes: nucleons (interleaved p/n) + electrons (e).
    /// Returns Vec<u8> where b'p' = proton, b'n' = neutron, b'e' = electron.
    fn atom_strands(z: usize, n: usize) -> Vec<u8> {
        let a = z + n;
        let mut strands = Vec::new();
        let mut pc = 0usize;
        let mut nc = 0usize;
        for k in 0..a {
            if k % 2 == 0 && pc < z {
                strands.push(b'p');
                pc += 1;
            } else if nc < n {
                strands.push(b'n');
                nc += 1;
            } else {
                strands.push(b'p');
                pc += 1;
            }
        }
        for _ in 0..z {
            strands.push(b'e');
        }
        strands
    }

    /// Crossing coefficient for strand pair.
    fn crossing_coeff(ti: u8, tj: u8, ha: &Float) -> Float {
        match (ti, tj) {
            (b'p', b'p') => fi(0),                        // pp: σ (d=0)
            (b'n', b'n') => Float::with_val(PREC, -ha),   // nn: σ⁻¹ (d=-h)
            (b'p', b'n') | (b'n', b'p') => Float::with_val(PREC, -ha) / 2, // pn: mixed
            (b'p', b'e') | (b'e', b'p') => Float::with_val(PREC, -ha),     // pe: σ⁻¹ (EM attraction)
            (b'e', b'e') => fi(0),                        // ee: σ (EM repulsion)
            _ => fi(0), // ne: identity (skip — handled by not adding crossing)
        }
    }

    fn is_identity_crossing(ti: u8, tj: u8) -> bool {
        (ti == b'n' && tj == b'e') || (ti == b'e' && tj == b'n')
    }

    /// Compute per-irrep Garside trace for molecular ordering.
    /// The ordering includes strands from both atoms.
    /// Bond crossings are inserted at generators between the two atoms.
    fn molecular_garside_trace(
        a_part: usize,
        b_part: usize,
        mol_ordering: &[u8],
        bond_generators: &[(usize, Float)],
        q: &Float,
    ) -> Float {
        let n = a_part + b_part;
        assert_eq!(n, mol_ordering.len());
        let ha = Float::with_val(PREC, q - Float::with_val(PREC, fi(1) / q));

        let tabs = generate_syt(a_part, b_part);
        let dim = tabs.len();
        if dim == 0 {
            return fi(0);
        }

        let mut tab_idx = HashMap::new();
        for (i, t) in tabs.iter().enumerate() {
            tab_idx.insert(t.clone(), i);
        }

        let mut total_trace = fi(0);

        for j in 0..dim {
            let mut v = vec![fi(0); dim];
            v[j] = fi(1);

            for level in 0..n - 1 {
                for sweep in (0..=level).rev() {
                    let ti = mol_ordering[sweep];
                    let tj = mol_ordering[level + 1];

                    if is_identity_crossing(ti, tj) {
                        continue;
                    }

                    let d_coeff = crossing_coeff(ti, tj, &ha);
                    apply_crossing_to_vec(&mut v, &tabs, &tab_idx, sweep, &d_coeff, q);
                }
            }

            for (gen, d_coeff) in bond_generators {
                apply_crossing_to_vec(&mut v, &tabs, &tab_idx, *gen, d_coeff, q);
            }

            total_trace += &v[j];
        }

        total_trace
    }

    pub fn run() {
        let args: Vec<String> = std::env::args().collect();
        if args.len() < 3 {
            eprintln!("hecke-molecular v15 — Molecular binding on full tower (192-bit MPFR)");
            eprintln!("Usage:");
            eprintln!("  hecke-molecular Z1,N1 Z2,N2 [--bond CROSSINGS] [--scan N]");
            eprintln!("Example:");
            eprintln!("  hecke-molecular 1,0 1,0                    # H₂ unbonded");
            eprintln!("  hecke-molecular 1,0 1,0 --bond -1,-2,-1    # H₂ with inv trefoil");
            eprintln!("  hecke-molecular 1,0 1,0 --scan 6           # H₂ scan 1-6 inv crossings");
            eprintln!("  hecke-molecular 6,6 1,0 --scan 6           # C-H scan");
            std::process::exit(1);
        }

        let q0 = compute_q0();
        let qi = Float::with_val(PREC, fi(1) / &q0);
        let ha = Float::with_val(PREC, &q0 - &qi);
        let neg_ha = Float::with_val(PREC, -&ha);

        let parse_atom = |s: &str| -> (usize, usize) {
            let parts: Vec<&str> = s.split(',').collect();
            (parts[0].parse().unwrap(), parts[1].parse().unwrap())
        };

        let (z1, n1) = parse_atom(&args[1]);
        let (z2, n2) = parse_atom(&args[2]);

        let strands_a = atom_strands(z1, n1);
        let strands_b = atom_strands(z2, n2);
        let mol_ordering: Vec<u8> = strands_a.iter().chain(strands_b.iter()).copied().collect();
        let n_total = mol_ordering.len();
        let n_a = strands_a.len();

        eprintln!("hecke-molecular v15 (192-bit MPFR)");
        eprintln!("  Atom A: Z={}, N={} ({} strands)", z1, n1, n_a);
        eprintln!("  Atom B: Z={}, N={} ({} strands)", z2, n2, strands_b.len());
        eprintln!("  Molecular: {} total strands", n_total);
        eprintln!("  q₀ = {}", fstr(&q0, 16));

        let bond_gen = n_a - 1;
        eprintln!("  Bond generator: σ_{}", bond_gen);

        let scan_mode = args.iter().position(|a| a == "--scan");
        let bond_arg = args.iter().position(|a| a == "--bond");

        let q_int = |k: i32| -> Float {
            Float::with_val(PREC, (fpowi(&q0, k) - fpowi(&q0, -k)) / &ha)
        };
        let alpha_em = Float::with_val(PREC, &qi / (q_int(9) * q_int(10)));
        let e_hartree = Float::with_val(PREC, fi(511_000) * &alpha_em) * &alpha_em;
        let two_q = Float::with_val(PREC, &q0 + &qi);
        let e_mol = Float::with_val(PREC, &e_hartree / Float::with_val(PREC, &two_q * &two_q));

        eprintln!("  E_mol = {} eV", fstr(&e_mol, 8));

        let partitions: Vec<(usize, usize)> = (0..=n_total / 2).map(|b| (n_total - b, b)).collect();
        let max_dim: usize = 5000;
        let ln_floor = Float::with_val(PREC, fi(10).pow(-300i32));

        if let Some(scan_pos) = scan_mode {
            let max_k: usize = args.get(scan_pos + 1).and_then(|s| s.parse().ok()).unwrap_or(6);

            eprintln!("\n  Scanning k = 0..{} inverse crossings at bond gen {}", max_k, bond_gen);

            let t0 = Instant::now();

            for k in 0..=max_k {
                let bond_crossings: Vec<(usize, Float)> =
                    (0..k).map(|_| (bond_gen, neg_ha.clone())).collect();

                let mut total_weighted = fi(0);

                for &(a, b) in &partitions {
                    let dim = generate_syt(a, b).len();
                    if dim == 0 || dim > max_dim {
                        continue;
                    }

                    let tr = molecular_garside_trace(a, b, &mol_ordering, &bond_crossings, &q0);
                    let w = Float::with_val(PREC, (dim as u64) * (dim as u64));
                    total_weighted += Float::with_val(PREC, &w * &tr);
                }

                eprintln!("  k={}: weighted_tr = {}", k, fstr(&total_weighted, 10));
            }

            eprintln!("\n  Per-irrep detail for each k:");
            for k in 0..=max_k {
                let bond_crossings: Vec<(usize, Float)> =
                    (0..k).map(|_| (bond_gen, neg_ha.clone())).collect();

                let mut phi1 = fi(0);

                for &(a, b) in &partitions {
                    let dim = generate_syt(a, b).len();
                    if dim == 0 || dim > max_dim {
                        continue;
                    }

                    let tr = molecular_garside_trace(a, b, &mol_ordering, &bond_crossings, &q0);
                    let tr_abs = tr.clone().abs();
                    if tr_abs > ln_floor {
                        phi1 += tr_abs.ln();
                    }

                    if k == 0 || k == 1 || k == 3 {
                        eprintln!("    k={}, λ=({},{}): dim={}, tr={}", k, a, b, dim, fstr(&tr, 10));
                    }
                }

                println!(
                    "{}",
                    serde_json::json!({
                        "k": k,
                        "phi1": fstr(&phi1, 16),
                        "e_mol": fstr(&e_mol, 10),
                    })
                );
            }

            let elapsed_ms = t0.elapsed().as_millis();
            eprintln!("\n  Total: {}ms", elapsed_ms);
        } else {
            let bond_crossings: Vec<(usize, Float)> = if let Some(bp) = bond_arg {
                args.get(bp + 1)
                    .map(|s| {
                        s.split(',')
                            .map(|g| {
                                let gi: i32 = g.parse().unwrap();
                                if gi >= 0 {
                                    (gi as usize, fi(0))
                                } else {
                                    ((-gi - 1) as usize, neg_ha.clone())
                                }
                            })
                            .collect()
                    })
                    .unwrap_or_default()
            } else {
                vec![]
            };

            eprintln!("  Bond crossings: {} at gen {}", bond_crossings.len(), bond_gen);

            let t0 = Instant::now();
            for &(a, b) in &partitions {
                let dim = generate_syt(a, b).len();
                if dim == 0 || dim > max_dim {
                    continue;
                }

                let tr = molecular_garside_trace(a, b, &mol_ordering, &bond_crossings, &q0);
                eprintln!("  λ=({},{}): dim={}, tr={}", a, b, dim, fstr(&tr, 10));
            }
            let elapsed_ms = t0.elapsed().as_millis();
            eprintln!("  Total: {}ms", elapsed_ms);
        }
    }
}

#[cfg(feature = "mpfr")]
fn main() {
    imp::run();
}

#[cfg(not(feature = "mpfr"))]
fn main() {
    eprintln!("hecke-molecular requires the `mpfr` feature");
    std::process::exit(2);
}
