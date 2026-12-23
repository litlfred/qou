// v19_nuclear_mass: Atomic mass table Z=1-20.
//
// Matches atom_mass_full_hecke.py EXACTLY:
//   - Nucleon-only ordering (no electrons in Hecke algebra)
//   - 3-channel Wedderburn: sym(1/6) + std(4/6) + alt(1/6)
//   - Per-generator vertex volumes: V̂_i = w_s·λ_s + w_d·(z·a+b) + w_a·λ_a
//   - Binding = Σ ln|V̂_i|
//   - Mass = Z·m_p + N·m_n + Z·m_e + κ·binding
//
// For molecular binding: same formula + bond crossings at boundary generator.

#[cfg(feature = "mpfr")]
mod imp {
    use hecke_engine::kg::dec;
    use num_bigint::BigInt;
    use num_rational::BigRational;
    use qou_constants::{codata, CodataValue};
    use rug::ops::Pow;
    use rug::Float;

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

    fn rational_to_mpfr(r: &BigRational) -> Float {
        let num = fparse(&r.numer().to_string());
        let den = fparse(&r.denom().to_string());
        Float::with_val(PREC, num / den)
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

    fn ame_nuclear_mass_mev_mpfr(z: u16, n: u16) -> Option<Float> {
        let row = qou_constants::ame2020_by_zn(z, n)?;
        let a = BigRational::from_integer(BigInt::from(row.a));
        let zr = BigRational::from_integer(BigInt::from(z));
        let u = dec(codata::U_MEV.value);
        let me = dec(codata::M_E_MEV.value);
        let delta = dec(row.mass_excess_kev?) / dec("1000");
        Some(rational_to_mpfr(&(a * u + delta - zr * me)))
    }

    pub fn run() {
        let m_e_mev = codata_mpfr(&codata::M_E_MEV);
        let m_p_mev = codata_mpfr(&codata::M_P_MEV);
        let m_n_mev = codata_mpfr(&codata::M_N_MEV);

        let q0 = compute_q0();
        let qi = Float::with_val(PREC, fi(1) / &q0);
        let ha = Float::with_val(PREC, &q0 - &qi);
        let half_ha = Float::with_val(PREC, &ha / 2);
        let neg_ha = Float::with_val(PREC, -&ha);
        let neg_half_ha = Float::with_val(PREC, -&half_ha);

        // z: trace convention D (SU(2)/Temperley-Lieb), z = q^3/(q^2+1).
        // Convention C (1/(q^{1/2}+q^{-1/2})) excised 2026-08-09; registry
        // docs/coordination/trace-convention-registry.md.
        let q2 = Float::with_val(PREC, &q0 * &q0);
        let q2_p1 = Float::with_val(PREC, &q2 + 1);
        let q3 = Float::with_val(PREC, &q2 * &q0);
        let z = Float::with_val(PREC, &q3 / &q2_p1);

        // Wedderburn weights for H₃(q) = 3 irreps of S₃
        // q-deformed (from paper): w_sym = q²/(q⁴+4q²+1), etc.
        let denom = Float::with_val(PREC, &q2 * &q2) + Float::with_val(PREC, &q2 * 4) + 1;
        let w_s = Float::with_val(PREC, &q2 / &denom);
        let q2_p1_sq = Float::with_val(PREC, &q2_p1 * &q2_p1);
        let w_d = Float::with_val(PREC, &q2_p1_sq / &denom);
        let w_a = Float::with_val(PREC, &q2 / &denom);

        eprintln!("v19: Nuclear mass table Z=1-20 (192-bit MPFR)");
        eprintln!("  q₀ = {}", fstr(&q0, 16));
        eprintln!("  Wedderburn: w_s={}, w_d={}, w_a={}", fstr(&w_s, 8), fstr(&w_d, 8), fstr(&w_a, 8));
        eprintln!("  z = {}", fstr(&z, 12));
        eprintln!();

        // Crossing coefficients: nucleon + electron
        // Strand types: 1=proton, 0=neutron, 2=electron
        let cc = |ti: i32, tj: i32| -> Option<(Float, Float)> {
            match (ti, tj) {
                (1, 1) => Some((fi(1), fi(0))),                // pp: σ
                (0, 0) => Some((fi(1), neg_ha.clone())),       // nn: σ⁻¹
                (1, 0) | (0, 1) => Some((fi(1), neg_half_ha.clone())), // pn: mixed
                (1, 2) | (2, 1) => Some((fi(1), neg_ha.clone())),      // pe: EM attraction
                (2, 2) => Some((fi(1), fi(0))),                // ee: EM repulsion
                (0, 2) | (2, 0) => None,                       // ne: identity (skip)
                _ => None,
            }
        };

        // Ground state ordering: interleaved nucleons + electrons
        let ordering = |p: usize, n: usize| -> Vec<i32> {
            let a = p + n;
            let mut ord = Vec::new();
            let mut pc = 0usize;
            let mut nc = 0usize;
            for k in 0..a {
                if k % 2 == 0 && pc < p {
                    ord.push(1);
                    pc += 1;
                } else if nc < n {
                    ord.push(0);
                    nc += 1;
                } else {
                    ord.push(1);
                    pc += 1;
                }
            }
            for _ in 0..p {
                ord.push(2);
            }
            ord
        };

        let ln_floor = Float::with_val(PREC, fi(10).pow(-300i32));

        // Per-generator 3-channel vertex volume (nucleons + electrons)
        let compute_binding = |p: usize, n: usize, include_gluon: bool| -> Float {
            let ord = ordering(p, n);
            let a = p + n;
            let total = ord.len();
            if total <= 1 {
                return fi(0);
            }

            let mut phi = fi(0);

            for i in 0..total - 1 {
                let mut lam_s = fi(1);
                let mut lam_a = fi(1);
                let mut ai = fi(0);
                let mut bi = fi(1);

                // Gluon: prepend crossings for nucleon at position i
                if include_gluon && i < a {
                    let n_gluon = if ord[i] == 1 { 2 } else { 4 };
                    for _ in 0..n_gluon {
                        lam_s *= &q0;
                        lam_a *= Float::with_val(PREC, -&qi);
                        let new_a = Float::with_val(PREC, &ai * &ha) + &bi;
                        let new_b = ai;
                        ai = new_a;
                        bi = new_b;
                    }
                }

                // Crossings with all strands j > i (nucleons + electrons)
                for j in i + 1..total {
                    if let Some((c, d)) = cc(ord[i], ord[j]) {
                        lam_s *= Float::with_val(PREC, &c * &q0) + &d;
                        let c_qi = Float::with_val(PREC, &c * &qi);
                        lam_a *= Float::with_val(PREC, -&c_qi) + &d;
                        let new_a = Float::with_val(PREC, &ai * &c) * &ha
                            + Float::with_val(PREC, &ai * &d)
                            + Float::with_val(PREC, &bi * &c);
                        let new_b = Float::with_val(PREC, &ai * &c) + Float::with_val(PREC, &bi * &d);
                        ai = new_a;
                        bi = new_b;
                    }
                }

                let v_std = Float::with_val(PREC, &z * &ai) + &bi;
                let v_full = Float::with_val(PREC, &w_s * &lam_s)
                    + Float::with_val(PREC, &w_d * &v_std)
                    + Float::with_val(PREC, &w_a * &lam_a);

                let v_abs = v_full.abs();
                if v_abs > ln_floor {
                    phi += v_abs.ln();
                }
            }

            phi
        };

        // Energy scale: κ = m_e (from the paper)
        let kappa = m_e_mev.clone();

        // AME2020 nuclear masses (MeV), A·u + Δ/1000 − Z·m_e, computed from the KG.
        let table: &[(usize, usize, &str)] = &[
            (1, 0, "H"),
            (2, 2, "He"),
            (3, 4, "Li"),
            (4, 5, "Be"),
            (5, 6, "B"),
            (6, 6, "C"),
            (7, 7, "N"),
            (8, 8, "O"),
            (9, 10, "F"),
            (10, 10, "Ne"),
            (11, 12, "Na"),
            (12, 12, "Mg"),
            (13, 14, "Al"),
            (14, 14, "Si"),
            (15, 16, "P"),
            (16, 16, "S"),
            (17, 18, "Cl"),
            (18, 22, "Ar"),
            (19, 20, "K"),
            (20, 20, "Ca"),
            (21, 24, "Sc"),
            (22, 26, "Ti"),
            (23, 28, "V"),
            (24, 28, "Cr"),
            (25, 30, "Mn"),
            (26, 30, "Fe"),
            (27, 32, "Co"),
            (28, 30, "Ni"),
            (29, 34, "Cu"),
            (30, 34, "Zn"),
            (31, 38, "Ga"),
            (32, 42, "Ge"),
            (33, 42, "As"),
            (34, 46, "Se"),
            (35, 44, "Br"),
            (36, 48, "Kr"),
            (37, 48, "Rb"),
            (38, 50, "Sr"),
            (39, 50, "Y"),
            (40, 52, "Zr"),
            (41, 52, "Nb"),
            (42, 54, "Mo"),
            (44, 58, "Ru"),
            (46, 60, "Pd"),
            (50, 70, "Sn"),
            (56, 82, "Ba"),
            (74, 110, "W"),
            (78, 117, "Pt"),
            (79, 118, "Au"),
            (82, 126, "Pb"),
            (90, 142, "Th"),
            (92, 146, "U"),
        ];
        let isotopes: Vec<(usize, usize, &str, Float)> = table
            .iter()
            .map(|&(z_idx, n_idx, sym)| {
                let m = ame_nuclear_mass_mev_mpfr(z_idx as u16, n_idx as u16)
                    .unwrap_or_else(|| panic!("no AME2020 row for Z={z_idx} N={n_idx}"));
                (z_idx, n_idx, sym, m)
            })
            .collect();

        println!(
            "{}",
            serde_json::json!({
                "engine": "v19",
                "precision_bits": PREC,
                "q0": fstr(&q0, 20),
                "w_s": fstr(&w_s, 16),
                "w_d": fstr(&w_d, 16),
                "w_a": fstr(&w_a, 16),
                "kappa": fstr(&kappa, 16),
                "gluon": true,
            })
        );

        eprintln!(
            "{:>4} {:>3} {:>3} {:>12} {:>12} {:>12} {:>12} {:>10}",
            "Atom", "Z", "N", "M_const", "binding", "M_pred", "M_obs", "err%"
        );
        eprintln!("{}", "-".repeat(74));

        let mut total_err = fi(0);
        let mut count: u64 = 0;

        for (zz, nn, sym, m_obs) in &isotopes {
            let zf = fi(*zz as i64);
            let nf = fi(*nn as i64);
            let m_const = Float::with_val(PREC, &zf * &m_p_mev)
                + Float::with_val(PREC, &nf * &m_n_mev)
                + Float::with_val(PREC, &zf * &m_e_mev);
            let binding = compute_binding(*zz, *nn, true);
            let m_pred = Float::with_val(PREC, &m_const + Float::with_val(PREC, &kappa * &binding));

            let dm = Float::with_val(PREC, &m_pred - m_obs);
            let err: Float = Float::with_val(PREC, &dm / m_obs) * 100;
            total_err += err.clone().abs();
            count += 1;

            eprintln!(
                "{:>4} {:>3} {:>3} {:>12} {:>12} {:>12} {:>12} {:>9}%",
                sym,
                zz,
                nn,
                fstr(&m_const, 10),
                fstr(&binding, 10),
                fstr(&m_pred, 10),
                fstr(m_obs, 10),
                fstr(&err, 6),
            );

            println!(
                "{}",
                serde_json::json!({
                    "atom": sym,
                    "Z": zz,
                    "N": nn,
                    "M_const": fstr(&m_const, 16),
                    "binding": fstr(&binding, 16),
                    "M_pred": fstr(&m_pred, 16),
                    "M_obs": fstr(m_obs, 16),
                    "err_pct": fstr(&err, 12),
                })
            );
        }

        let mae = Float::with_val(PREC, &total_err / count);
        eprintln!("\nMean absolute error: {}%", fstr(&mae, 8));
        println!(
            "{}",
            serde_json::json!({
                "summary": true,
                "mae_pct": fstr(&mae, 12),
                "n_atoms": count,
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
    eprintln!("hecke-mass requires the `mpfr` feature");
    std::process::exit(2);
}
