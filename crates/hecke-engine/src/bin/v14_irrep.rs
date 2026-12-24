// v14_irrep: Per-irrep Garside computation via Young's seminormal form.
//
// For typed quark orderings with 2-letter alphabet {u,d}, only
// 2-row partitions of S_n contribute (Schur-Weyl duality).
// This reduces 385 irreps of S_18 to just 10.
//
// Each irrep λ = (a,b) has dimension d_λ. The Garside element Δ_n
// is computed as a product of 153 crossing matrices (for n=18),
// each d_λ × d_λ. Only 2 matrices in memory at once (result + crossing).
//
// Memory: 2 × d² × 8 bytes. For d=13260: 2.8 GB.
// Time: d² × n_crossings per irrep, parallelizable across irreps.
//
// Usage:
//   hecke-irrep ORDERING [max_dim]

#[cfg(feature = "mpfr")]
mod imp {
    use qou_constants::{codata, CodataValue};
    use rayon::prelude::*;
    use rug::ops::Pow;
    use rug::Float;
    use std::cmp::Ordering;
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

    fn isqrt_usize(n: usize) -> usize {
        if n < 2 {
            return n;
        }
        let mut x = n;
        let mut y = (x + 1) / 2;
        while y < x {
            x = y;
            y = (x + n / x) / 2;
        }
        x
    }

    // ════════════════════════════════════════════════════════════════
    // Standard Young tableaux for 2-row partitions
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

    /// Content of value v (1-indexed) in tableau T: col - row.
    fn syt_content(tab: &[bool], v: usize) -> i32 {
        let mut r1_count = 0;
        let mut r2_count = 0;
        for &in_r1 in tab.iter().take(v) {
            if in_r1 {
                r1_count += 1;
            } else {
                r2_count += 1;
            }
        }
        if tab[v - 1] {
            (r1_count - 1) as i32
        } else {
            (r2_count - 1) as i32 - 1
        }
    }

    /// Swap values k and k+1 in tableau. Returns None if result is not standard.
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

    // ════════════════════════════════════════════════════════════════
    // Per-irrep Garside computation
    // ════════════════════════════════════════════════════════════════

    /// Compute σ_{gen_k} matrix element for two tableaux in seminormal form.
    /// Returns (diagonal, off_diagonal_to_swapped).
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

    /// Build the crossing list for the Garside staircase.
    fn garside_crossings(n: usize) -> Vec<(usize, usize)> {
        let mut crossings = Vec::new();
        for level in 0..n - 1 {
            for sweep in (0..=level).rev() {
                crossings.push((sweep, level + 1));
            }
        }
        crossings
    }

    /// Compute tr(ρ_λ(Δ_n)) for BOTH parent and daughter orderings
    /// with common-prefix optimization.
    fn garside_trace_pair(
        a: usize,
        b: usize,
        par_ordering: &[u8],
        dau_ordering: &[u8],
        q: &Float,
    ) -> (Float, Float) {
        let n = a + b;
        assert_eq!(n, par_ordering.len());
        assert_eq!(n, dau_ordering.len());

        let ha = Float::with_val(PREC, q - Float::with_val(PREC, fi(1) / q));
        let neg_ha = Float::with_val(PREC, -&ha);
        let neg_half_ha: Float = Float::with_val(PREC, -&ha) / 2;
        let zero_tol = Float::with_val(PREC, fi(10).pow(-300i32));

        let tabs = generate_syt(a, b);
        let dim = tabs.len();
        if dim == 0 {
            return (fi(0), fi(0));
        }

        let mut tab_idx: HashMap<Vec<bool>, usize> = HashMap::new();
        for (i, t) in tabs.iter().enumerate() {
            tab_idx.insert(t.clone(), i);
        }

        let crossings = garside_crossings(n);

        let differs: Vec<bool> = crossings
            .iter()
            .map(|&(s, l)| par_ordering[s] != dau_ordering[s] || par_ordering[l] != dau_ordering[l])
            .collect();

        let first_diff = differs.iter().position(|&d| d).unwrap_or(crossings.len());
        let last_diff = differs.iter().rposition(|&d| d).unwrap_or(0);

        let apply_section =
            |result: &mut Vec<Float>, crossings_slice: &[(usize, usize)], ordering: &[u8]| {
                for &(sweep, level_plus_1) in crossings_slice {
                    let ti = ordering[sweep];
                    let tj = ordering[level_plus_1];
                    let d_coeff = match (ti, tj) {
                        (b'p', b'p') | (b'u', b'u') => fi(0),
                        (b'n', b'n') | (b'd', b'd') => neg_ha.clone(),
                        _ => neg_half_ha.clone(),
                    };

                    let mut new_result = vec![fi(0); dim * dim];
                    for j in 0..dim {
                        let (diag, off) = seminormal_entry(&tabs[j], sweep, q);
                        let diag_total = Float::with_val(PREC, &diag + &d_coeff);
                        let swap_info = if let Some(off_val) = off {
                            if let Some(swapped) = syt_swap(&tabs[j], sweep + 1) {
                                tab_idx.get(&swapped).map(|&j2| (j2, off_val))
                            } else {
                                None
                            }
                        } else {
                            None
                        };
                        for i in 0..dim {
                            let r_ij = &result[i * dim + j];
                            if r_ij.clone().abs() < zero_tol {
                                continue;
                            }
                            new_result[i * dim + j] += Float::with_val(PREC, r_ij * &diag_total);
                            if let Some((j2, ref off_val)) = swap_info {
                                new_result[i * dim + j2] += Float::with_val(PREC, r_ij * off_val);
                            }
                        }
                    }
                    *result = new_result;
                }
            };

        let prefix = &crossings[..first_diff];
        let mut prefix_result = vec![fi(0); dim * dim];
        for i in 0..dim {
            prefix_result[i * dim + i] = fi(1);
        }
        apply_section(&mut prefix_result, prefix, par_ordering);

        if first_diff >= crossings.len() {
            let mut tr = fi(0);
            for i in 0..dim {
                tr += &prefix_result[i * dim + i];
            }
            return (tr.clone(), tr);
        }

        let branch = &crossings[first_diff..=last_diff.min(crossings.len() - 1)];
        let mut par_result = prefix_result.clone();
        let mut dau_result = prefix_result;
        apply_section(&mut par_result, branch, par_ordering);
        apply_section(&mut dau_result, branch, dau_ordering);

        let suffix = &crossings[last_diff + 1..];
        apply_section(&mut par_result, suffix, par_ordering);
        apply_section(&mut dau_result, suffix, dau_ordering);

        let mut tr_par = fi(0);
        let mut tr_dau = fi(0);
        for i in 0..dim {
            tr_par += &par_result[i * dim + i];
            tr_dau += &dau_result[i * dim + i];
        }

        (tr_par, tr_dau)
    }

    /// Compute tr(ρ_λ(Δ_n)) for a typed quark ordering (single).
    #[allow(dead_code)]
    fn garside_trace(a: usize, b: usize, quark_ordering: &[u8], q: &Float) -> Float {
        let n = a + b;
        assert_eq!(n, quark_ordering.len());

        let ha = Float::with_val(PREC, q - Float::with_val(PREC, fi(1) / q));
        let neg_ha = Float::with_val(PREC, -&ha);
        let neg_half_ha: Float = Float::with_val(PREC, -&ha) / 2;

        let tabs = generate_syt(a, b);
        let dim = tabs.len();
        if dim == 0 {
            return fi(0);
        }

        let mut tab_idx: HashMap<Vec<bool>, usize> = HashMap::new();
        for (i, t) in tabs.iter().enumerate() {
            tab_idx.insert(t.clone(), i);
        }

        let mut result = vec![fi(0); dim * dim];
        for i in 0..dim {
            result[i * dim + i] = fi(1);
        }

        for level in 0..n - 1 {
            for sweep in (0..=level).rev() {
                let ti = quark_ordering[sweep];
                let tj = quark_ordering[level + 1];
                let d_coeff = match (ti, tj) {
                    (b'u', b'u') | (b'p', b'p') => fi(0),
                    (b'd', b'd') | (b'n', b'n') => neg_ha.clone(),
                    _ => neg_half_ha.clone(),
                };

                let mut processed = vec![false; dim];
                for j in 0..dim {
                    if processed[j] {
                        continue;
                    }
                    let (diag_j, off_j) = seminormal_entry(&tabs[j], sweep, q);
                    let dj = Float::with_val(PREC, &diag_j + &d_coeff);

                    if let Some(off_val_j) = off_j {
                        if let Some(swapped) = syt_swap(&tabs[j], sweep + 1) {
                            if let Some(&j2) = tab_idx.get(&swapped) {
                                if !processed[j2] {
                                    let (diag_j2, off_j2_opt) =
                                        seminormal_entry(&tabs[j2], sweep, q);
                                    let dj2 = Float::with_val(PREC, &diag_j2 + &d_coeff);
                                    let off_val_j2 = if let Some(sw2) = syt_swap(&tabs[j2], sweep + 1)
                                    {
                                        if tab_idx.get(&sw2) == Some(&j) {
                                            off_j2_opt.unwrap_or_else(|| fi(0))
                                        } else {
                                            fi(0)
                                        }
                                    } else {
                                        fi(0)
                                    };

                                    for i in 0..dim {
                                        let rj = result[i * dim + j].clone();
                                        let rj2 = result[i * dim + j2].clone();
                                        result[i * dim + j] = Float::with_val(PREC, &rj * &dj)
                                            + Float::with_val(PREC, &rj2 * &off_val_j2);
                                        result[i * dim + j2] = Float::with_val(PREC, &rj * &off_val_j)
                                            + Float::with_val(PREC, &rj2 * &dj2);
                                    }
                                    processed[j] = true;
                                    processed[j2] = true;
                                    continue;
                                }
                            }
                        }
                    }

                    if !processed[j] {
                        for i in 0..dim {
                            result[i * dim + j] *= &dj;
                        }
                        processed[j] = true;
                    }
                }
            }
        }

        let mut tr = fi(0);
        for i in 0..dim {
            tr += &result[i * dim + i];
        }
        tr
    }

    // ════════════════════════════════════════════════════════════════
    // Vector action: O(dim) per crossing instead of O(dim²)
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

    fn garside_vec_action(
        a: usize,
        b: usize,
        quark_ordering: &[u8],
        initial: &[Float],
        q: &Float,
    ) -> Vec<Float> {
        let n = a + b;
        let ha = Float::with_val(PREC, q - Float::with_val(PREC, fi(1) / q));
        let neg_ha = Float::with_val(PREC, -&ha);
        let neg_half_ha: Float = Float::with_val(PREC, -&ha) / 2;
        let tabs = generate_syt(a, b);

        let mut tab_idx: HashMap<Vec<bool>, usize> = HashMap::new();
        for (i, t) in tabs.iter().enumerate() {
            tab_idx.insert(t.clone(), i);
        }

        let mut vec = initial.to_vec();
        for level in 0..n - 1 {
            for sweep in (0..=level).rev() {
                let ti = quark_ordering[sweep];
                let tj = quark_ordering[level + 1];
                let d_coeff = match (ti, tj) {
                    (b'u', b'u') | (b'p', b'p') => fi(0),
                    (b'd', b'd') | (b'n', b'n') => neg_ha.clone(),
                    _ => neg_half_ha.clone(),
                };
                apply_crossing_to_vec(&mut vec, &tabs, &tab_idx, sweep, &d_coeff, q);
            }
        }
        vec
    }

    // ════════════════════════════════════════════════════════════════
    // Knot operator eigenvectors (confinement)
    // ════════════════════════════════════════════════════════════════

    fn knot_braid(name: &str) -> Vec<i32> {
        match name {
            "T23" | "trefoil" => vec![1, 2, 1],
            "T25" | "cinquefoil" => vec![1, 2, 1, 2, 1],
            "T34" => vec![1, 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3],
            "T35" | "weak" => vec![1, 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3],
            "borromean" | "B3" => vec![1, -2, 1, -2, 1, -2],
            "figure8" | "41" => vec![1, -2, 1, -2],
            _ => vec![1, 2, 1],
        }
    }

    fn apply_knot_to_vec(
        vec: &mut [Float],
        tabs: &[Vec<bool>],
        tab_idx: &HashMap<Vec<bool>, usize>,
        braid: &[i32],
        q: &Float,
    ) {
        let ha = Float::with_val(PREC, q - Float::with_val(PREC, fi(1) / q));
        let neg_ha = Float::with_val(PREC, -&ha);
        for &gen in braid {
            let (sweep, d_coeff) = if gen >= 0 {
                (gen as usize, fi(0))
            } else {
                ((-gen - 1) as usize, neg_ha.clone())
            };
            apply_crossing_to_vec(vec, tabs, tab_idx, sweep, &d_coeff, q);
        }
    }

    fn vec_norm(v: &[Float]) -> Float {
        let mut s = fi(0);
        for x in v {
            s += Float::with_val(PREC, x * x);
        }
        s.sqrt()
    }

    fn knot_eigenvector_min(
        a: usize,
        b: usize,
        knot_name: &str,
        q: &Float,
        n_iter: usize,
    ) -> (Vec<Float>, Float) {
        let tabs = generate_syt(a, b);
        let dim = tabs.len();
        if dim == 0 {
            return (vec![], fi(0));
        }

        let mut tab_idx: HashMap<Vec<bool>, usize> = HashMap::new();
        for (i, t) in tabs.iter().enumerate() {
            tab_idx.insert(t.clone(), i);
        }

        let braid = knot_braid(knot_name);
        let zero_tol = Float::with_val(PREC, fi(10).pow(-300i32));
        let inv_sqrt_dim = Float::with_val(PREC, fi(1) / Float::with_val(PREC, dim as u64).sqrt());

        let mut v = vec![inv_sqrt_dim.clone(); dim];
        let mut lambda_max = fi(0);
        for _ in 0..n_iter {
            apply_knot_to_vec(&mut v, &tabs, &tab_idx, &braid, q);
            let norm = vec_norm(&v);
            if norm < zero_tol {
                break;
            }
            let mut sum_v = fi(0);
            for x in &v {
                sum_v += x;
            }
            let sign = match sum_v.cmp0() {
                Some(Ordering::Less) => -1,
                _ => 1,
            };
            lambda_max = Float::with_val(PREC, &norm * sign);
            for x in v.iter_mut() {
                *x /= &norm;
            }
        }
        let shift_factor = Float::with_val(PREC, fi(11) / 10);
        lambda_max = Float::with_val(PREC, lambda_max.abs() * &shift_factor);

        let mut v = vec![inv_sqrt_dim; dim];
        let mut lambda_shifted = fi(0);
        for _ in 0..n_iter {
            let mut kv = v.clone();
            apply_knot_to_vec(&mut kv, &tabs, &tab_idx, &braid, q);
            for j in 0..dim {
                v[j] = Float::with_val(PREC, &lambda_max * &v[j]) - &kv[j];
            }
            let norm = vec_norm(&v);
            if norm < zero_tol {
                break;
            }
            lambda_shifted = norm.clone();
            for x in v.iter_mut() {
                *x /= &norm;
            }
        }
        let lambda_min = Float::with_val(PREC, &lambda_max - &lambda_shifted);

        (v, lambda_min)
    }

    // ════════════════════════════════════════════════════════════════
    // Main
    // ════════════════════════════════════════════════════════════════

    pub fn run() {
        let args: Vec<String> = std::env::args().collect();
        if args.len() < 2 {
            eprintln!("hecke-irrep v14 — Per-irrep Garside via Young's seminormal form (192-bit MPFR)");
            eprintln!("Usage:");
            eprintln!("  hecke-irrep PARENT DAUGHTER [max_dim]     # matrix mode (full trace)");
            eprintln!("  hecke-irrep --vector PARENT DAUGHTER      # vector mode (all diagonals)");
            eprintln!("  hecke-irrep --confine PARENT DAUGHTER [KNOT]  # confinement eigenvector");
            eprintln!("  hecke-irrep --knots PARENT DAUGHTER       # all 6 knot operators");
            std::process::exit(1);
        }

        let mode = if args[1] == "--vector" {
            "vector"
        } else if args[1] == "--confine" {
            "confine"
        } else if args[1] == "--knots" {
            "knots"
        } else {
            "matrix"
        };

        let arg_offset = if mode != "matrix" { 1 } else { 0 };

        let m_e_mev = codata_mpfr(&codata::M_E_MEV);
        let q0 = compute_q0();

        let par_str = &args[1 + arg_offset];
        let dau_str = if args.len() > 2 + arg_offset {
            &args[2 + arg_offset]
        } else {
            par_str
        };
        let max_dim: usize = args
            .get(3 + arg_offset)
            .and_then(|s| s.parse().ok())
            .unwrap_or(usize::MAX);

        let par_types: Vec<u8> = par_str
            .chars()
            .map(|c| match c {
                'u' | 'p' | '1' => b'p',
                _ => b'n',
            })
            .collect();
        let dau_types: Vec<u8> = dau_str
            .chars()
            .map(|c| match c {
                'u' | 'p' | '1' => b'p',
                _ => b'n',
            })
            .collect();

        let n = par_types.len();
        assert_eq!(n, dau_types.len(), "Parent and daughter must have same length");

        eprintln!("hecke-irrep v14 — q₀ = {} (mode: {}, 192-bit MPFR)", fstr(&q0, 16), mode);
        eprintln!("  parent:   {} (n={})", par_str, n);
        eprintln!("  daughter: {}", dau_str);

        if mode == "confine" || mode == "knots" {
            let all_knots = vec!["trefoil", "cinquefoil", "T34", "weak", "borromean", "figure8"];
            let knot_names: Vec<&str> = if mode == "knots" {
                all_knots
                    .into_iter()
                    .filter(|kn| {
                        let max_gen = knot_braid(kn)
                            .iter()
                            .map(|g| if *g >= 0 { *g } else { -g - 1 })
                            .max()
                            .unwrap_or(0);
                        (max_gen as usize + 1) < n
                    })
                    .collect()
            } else {
                let kn = args.get(3 + arg_offset).map(|s| s.as_str()).unwrap_or("borromean");
                vec![kn]
            };

            let partitions: Vec<(usize, usize)> = (0..=n / 2).map(|b| (n - b, b)).collect();
            let t_total = Instant::now();

            for knot_name in &knot_names {
                let mut total_dme = fi(0);
                eprintln!(
                    "\n  Knot: {} ({})",
                    knot_name,
                    knot_braid(knot_name)
                        .iter()
                        .map(|g| if *g >= 0 {
                            format!("σ{}", g)
                        } else {
                            format!("σ{}⁻¹", -g - 1)
                        })
                        .collect::<Vec<_>>()
                        .join("·")
                );

                for &(a, b) in &partitions {
                    let tabs = generate_syt(a, b);
                    let dim = tabs.len();
                    if dim == 0 || dim > max_dim {
                        continue;
                    }

                    let t0 = Instant::now();
                    let (eigvec, lambda_min) = knot_eigenvector_min(a, b, knot_name, &q0, 50);
                    if eigvec.is_empty() {
                        continue;
                    }

                    let v_par = garside_vec_action(a, b, &par_types, &eigvec, &q0);
                    let v_dau = garside_vec_action(a, b, &dau_types, &eigvec, &q0);

                    let mut me_par = fi(0);
                    let mut me_dau = fi(0);
                    for (e, (vp, vd)) in eigvec.iter().zip(v_par.iter().zip(v_dau.iter())) {
                        me_par += Float::with_val(PREC, e * vp);
                        me_dau += Float::with_val(PREC, e * vd);
                    }
                    let dme = Float::with_val(PREC, &me_par - &me_dau);
                    total_dme += &dme;

                    eprintln!(
                        "    λ=({},{}): dim={:>6}, λ_min={}, Δme={}, {}ms",
                        a,
                        b,
                        dim,
                        fstr(&lambda_min, 8),
                        fstr(&dme, 10),
                        t0.elapsed().as_millis()
                    );
                }

                let q_pred = Float::with_val(PREC, total_dme.clone().abs() * &m_e_mev);
                eprintln!(
                    "  {} → Q = {} MeV (Σ Δme = {})",
                    knot_name,
                    fstr(&q_pred, 8),
                    fstr(&total_dme, 12)
                );

                println!(
                    "{}",
                    serde_json::json!({
                        "knot": knot_name,
                        "total_dme": fstr(&total_dme, 18),
                        "q_mev": fstr(&q_pred, 12),
                    })
                );
            }

            eprintln!("\n  Total: {}ms", t_total.elapsed().as_millis());
            return;
        }

        if mode == "vector" {
            let partitions: Vec<(usize, usize)> = (0..=n / 2).map(|b| (n - b, b)).collect();
            let t_total = Instant::now();
            let mut total_dtr = fi(0);

            for &(a, b) in &partitions {
                let tabs = generate_syt(a, b);
                let dim = tabs.len();
                if dim == 0 || dim > max_dim {
                    continue;
                }

                let t0 = Instant::now();
                let mut sum_dme = fi(0);

                for j in 0..dim {
                    let mut e_j = vec![fi(0); dim];
                    e_j[j] = fi(1);

                    let v_par = garside_vec_action(a, b, &par_types, &e_j, &q0);
                    let v_dau = garside_vec_action(a, b, &dau_types, &e_j, &q0);

                    sum_dme += Float::with_val(PREC, &v_par[j] - &v_dau[j]);
                }
                total_dtr += &sum_dme;

                eprintln!(
                    "  λ=({},{}): dim={:>6}, Δtr={}, {}ms",
                    a,
                    b,
                    dim,
                    fstr(&sum_dme, 10),
                    t0.elapsed().as_millis()
                );
            }

            let q_pred = Float::with_val(PREC, total_dtr.clone().abs() * &m_e_mev);
            let elapsed_ms = t_total.elapsed().as_millis();
            eprintln!("\n  Σ Δtr = {}", fstr(&total_dtr, 14));
            eprintln!("  Q = |Σ Δtr| × m_e = {} MeV", fstr(&q_pred, 8));
            eprintln!("  Total: {}ms", elapsed_ms);
            println!(
                "{}",
                serde_json::json!({
                    "mode": "vector",
                    "total_dtr": fstr(&total_dtr, 18),
                    "q_mev": fstr(&q_pred, 12),
                    "elapsed_ms": elapsed_ms,
                })
            );
            return;
        }

        // ── Matrix mode (original) ──────────────────────────────────
        let partitions: Vec<(usize, usize)> = (0..=n / 2).map(|b| (n - b, b)).collect();

        eprintln!("  {} two-row irreps", partitions.len());

        let t_total = Instant::now();

        let mem_limit: usize = 2 * 1024 * 1024 * 1024; // 2 GB budget
        let dim_threshold = isqrt_usize(mem_limit / 16);

        eprintln!(
            "  Memory budget: {} GB, parallel threshold: dim ≤ {}",
            mem_limit / (1024 * 1024 * 1024),
            dim_threshold
        );

        let mut small_parts: Vec<(usize, usize)> = Vec::new();
        let mut large_parts: Vec<(usize, usize)> = Vec::new();

        for &(a, b) in &partitions {
            let dim = generate_syt(a, b).len();
            if dim > max_dim {
                continue;
            }
            if dim <= dim_threshold {
                small_parts.push((a, b));
            } else {
                large_parts.push((a, b));
            }
        }

        eprintln!(
            "  {} small irreps (parallel), {} large irreps (sequential)",
            small_parts.len(),
            large_parts.len()
        );

        let small_results: Vec<(usize, usize, usize, Float, Float, Float, u128)> = small_parts
            .par_iter()
            .map(|&(a, b)| {
                let dim = generate_syt(a, b).len();
                let t0 = Instant::now();
                let (tr_par, tr_dau) = garside_trace_pair(a, b, &par_types, &dau_types, &q0);
                let dtr = Float::with_val(PREC, &tr_par - &tr_dau);
                let elapsed_ms = t0.elapsed().as_millis();
                eprintln!(
                    "  λ=({},{}): dim={:>6}, Δtr={}, {}ms",
                    a,
                    b,
                    dim,
                    fstr(&dtr, 10),
                    elapsed_ms
                );
                (a, b, dim, tr_par, tr_dau, dtr, elapsed_ms)
            })
            .collect();

        let mut large_results: Vec<(usize, usize, usize, Float, Float, Float, u128)> = Vec::new();
        for &(a, b) in &large_parts {
            let dim = generate_syt(a, b).len();
            let mem_mb = 3 * dim * dim * 8 / (1024 * 1024);
            eprintln!("  λ=({},{}): dim={:>6} ({} MB, prefix/branch/suffix) ...", a, b, dim, mem_mb);
            let t0 = Instant::now();
            let (tr_par, tr_dau) = garside_trace_pair(a, b, &par_types, &dau_types, &q0);
            let dtr = Float::with_val(PREC, &tr_par - &tr_dau);
            let elapsed_ms = t0.elapsed().as_millis();
            eprintln!("    Δtr={}, {}ms", fstr(&dtr, 10), elapsed_ms);
            large_results.push((a, b, dim, tr_par, tr_dau, dtr, elapsed_ms));
        }

        let mut results = small_results;
        results.extend(large_results);
        results.sort_by_key(|r| r.1);

        let mut total_dtr = fi(0);
        for r in &results {
            total_dtr += &r.5;
        }
        let q_pred = Float::with_val(PREC, total_dtr.clone().abs() * &m_e_mev);
        let elapsed_ms = t_total.elapsed().as_millis();

        eprintln!("\n  Σ Δtr = {}", fstr(&total_dtr, 14));
        eprintln!("  Q = |Σ Δtr| × m_e = {} MeV", fstr(&q_pred, 8));
        eprintln!("  Total: {}ms", elapsed_ms);

        let irreps_json: Vec<serde_json::Value> = results
            .iter()
            .map(|(a, b, dim, tr_p, tr_d, dtr, t_ms)| {
                serde_json::json!({
                    "a": a,
                    "b": b,
                    "dim": dim,
                    "tr_par": fstr(tr_p, 18),
                    "tr_dau": fstr(tr_d, 18),
                    "dtr": fstr(dtr, 18),
                    "time_ms": t_ms,
                })
            })
            .collect();

        println!(
            "{}",
            serde_json::json!({
                "parent": par_str,
                "daughter": dau_str,
                "n": n,
                "n_irreps": results.len(),
                "irreps": irreps_json,
                "total_dtr": fstr(&total_dtr, 18),
                "q_mev": fstr(&q_pred, 12),
                "q0": fstr(&q0, 20),
                "m_e_mev": fstr(&m_e_mev, 16),
                "elapsed_ms": elapsed_ms,
            })
        );
    }
}

#[cfg(feature = "mpfr")]
fn main() {
    imp::run();
}

#[cfg(not(feature = "mpfr"))]
fn main() {
    eprintln!("hecke-irrep requires the `mpfr` feature");
    std::process::exit(2);
}
