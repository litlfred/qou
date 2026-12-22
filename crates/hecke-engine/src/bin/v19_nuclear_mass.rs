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

use std::sync::LazyLock;

fn vol_figure_eight() -> f64 {
    #[cfg(feature = "mpfr")]
    {
        qou_constants::q0::compute_vol_figure_eight(128).to_f64()
    }
    #[cfg(not(feature = "mpfr"))]
    {
        "2.029883212819307".parse().unwrap()
    }
}

/// From the KG ([`qou_constants::codata::MMU_OVER_ME`], default CODATA edition), issue #11247.
static MASS_RATIO_MU_E: LazyLock<f64> = LazyLock::new(|| hecke_engine::kg::value_f64(&qou_constants::codata::MMU_OVER_ME));
/// From the KG ([`qou_constants::codata::M_E_MEV`], default CODATA edition), issue #11247.
static M_E_MEV: LazyLock<f64> = LazyLock::new(|| hecke_engine::kg::value_f64(&qou_constants::codata::M_E_MEV));
/// From the KG ([`qou_constants::codata::M_P_MEV`], default CODATA edition), issue #11247.
static M_P_MEV: LazyLock<f64> = LazyLock::new(|| hecke_engine::kg::value_f64(&qou_constants::codata::M_P_MEV));
/// From the KG ([`qou_constants::codata::M_N_MEV`], default CODATA edition), issue #11247.
static M_N_MEV: LazyLock<f64> = LazyLock::new(|| hecke_engine::kg::value_f64(&qou_constants::codata::M_N_MEV));

fn compute_q0() -> f64 {
    let hbar_q = (vol_figure_eight() / *MASS_RATIO_MU_E).sqrt();
    1.0 / (1.0 - hbar_q)
}

fn main() {
    let q0 = compute_q0();
    let qi = 1.0 / q0;
    let ha = q0 - qi;
    // z: trace convention D (SU(2)/Temperley-Lieb), z = q^3/(q^2+1).
    // Convention C (1/(q^{1/2}+q^{-1/2})) excised 2026-08-09; registry
    // docs/coordination/trace-convention-registry.md.
    let z = q0 * q0 * q0 / (q0 * q0 + 1.0);

    // Wedderburn weights for H₃(q) = 3 irreps of S₃
    // Integer: w_sym = 1/6, w_std = 4/6, w_alt = 1/6
    // q-deformed (from paper): w_sym = q²/(q⁴+4q²+1), etc.
    let q2 = q0 * q0;
    let denom = q2*q2 + 4.0*q2 + 1.0;
    let w_s = q2 / denom;
    let w_d = (q2 + 1.0) * (q2 + 1.0) / denom;
    let w_a = q2 / denom;

    eprintln!("v19: Nuclear mass table Z=1-20");
    eprintln!("  q₀ = {:.15}", q0);
    eprintln!("  Wedderburn: w_s={:.6}, w_d={:.6}, w_a={:.6}", w_s, w_d, w_a);
    eprintln!("  z = {:.10}", z);
    eprintln!();

    // Crossing coefficients: nucleon + electron
    // Strand types: 1=proton, 0=neutron, 2=electron
    let cc = |ti: i32, tj: i32| -> Option<(f64, f64)> {
        match (ti, tj) {
            (1, 1) => Some((1.0, 0.0)),         // pp: σ
            (0, 0) => Some((1.0, -ha)),          // nn: σ⁻¹
            (1, 0) | (0, 1) => Some((1.0, -ha / 2.0)), // pn: mixed
            (1, 2) | (2, 1) => Some((1.0, -ha)), // pe: EM attraction
            (2, 2) => Some((1.0, 0.0)),          // ee: EM repulsion
            (0, 2) | (2, 0) => None,             // ne: identity (skip)
            _ => None,
        }
    };

    // Ground state ordering: interleaved nucleons + electrons
    let ordering = |p: usize, n: usize| -> Vec<i32> {
        let a = p + n;
        let mut ord = Vec::new();
        let mut pc = 0usize; let mut nc = 0usize;
        for k in 0..a {
            if k % 2 == 0 && pc < p { ord.push(1); pc += 1; }
            else if nc < n { ord.push(0); nc += 1; }
            else { ord.push(1); pc += 1; }
        }
        // Append Z electrons
        for _ in 0..p { ord.push(2); }
        ord
    };

    // Per-generator 3-channel vertex volume (nucleons + electrons)
    let compute_binding = |p: usize, n: usize, include_gluon: bool| -> f64 {
        let ord = ordering(p, n);
        let a = p + n; // number of nucleons (for gluon)
        let total = ord.len();
        if total <= 1 { return 0.0; }

        let mut phi = 0.0f64;

        for i in 0..total-1 {
            let mut lam_s = 1.0f64;
            let mut lam_a = 1.0f64;
            let mut ai = 0.0f64;
            let mut bi = 1.0f64;

            // Gluon: prepend crossings for nucleon at position i
            if include_gluon && i < a {
                let n_gluon = if ord[i] == 1 { 2 } else { 4 };
                for _ in 0..n_gluon {
                    let (c, d) = (1.0, 0.0);
                    lam_s *= c * q0 + d;
                    lam_a *= -c * qi + d;
                    let new_a = ai * c * ha + ai * d + bi * c;
                    let new_b = ai * c + bi * d;
                    ai = new_a; bi = new_b;
                }
            }

            // Crossings with all strands j > i (nucleons + electrons)
            for j in i+1..total {
                if let Some((c, d)) = cc(ord[i], ord[j]) {
                    lam_s *= c * q0 + d;
                    lam_a *= -c * qi + d;
                    let new_a = ai * c * ha + ai * d + bi * c;
                    let new_b = ai * c + bi * d;
                    ai = new_a; bi = new_b;
                }
                // ne crossings return None → skipped (identity)
            }

            let v_std = z * ai + bi;
            let v_full = w_s * lam_s + w_d * v_std + w_a * lam_a;

            if v_full.abs() > 1e-300 {
                phi += v_full.abs().ln();
            }
        }

        phi
    };

    // Energy scale: κ = m_e (from the paper)
    let kappa = *M_E_MEV;

    // AME2020 nuclear masses (MeV), A·u + Δ/1000 − Z·m_e, computed from the KG
    // (hecke_engine::kg::ame_nuclear_mass_mev; library/ame-2020 + the default CODATA
    // edition for u and m_e). They were typed by hand, several marked "approximate"
    // (issue #11247). Most abundant stable isotope.
    let table: &[(usize, usize, &str)] = &[
        (1, 0, "H"),
        (2, 2, "He"),   // Period 2
        (3, 4, "Li"),
        (4, 5, "Be"),
        (5, 6, "B"),
        (6, 6, "C"),
        (7, 7, "N"),
        (8, 8, "O"),
        (9, 10, "F"),
        (10, 10, "Ne"),   // Period 3
        (11, 12, "Na"),
        (12, 12, "Mg"),
        (13, 14, "Al"),
        (14, 14, "Si"),
        (15, 16, "P"),
        (16, 16, "S"),
        (17, 18, "Cl"),
        (18, 22, "Ar"),   // Period 4
        (19, 20, "K"),
        (20, 20, "Ca"),   // Period 4 (AME2020)
        (21, 24, "Sc"),   // ⁴⁵Sc
        (22, 26, "Ti"),   // ⁴⁸Ti
        (23, 28, "V"),   // ⁵¹V
        (24, 28, "Cr"),   // ⁵²Cr
        (25, 30, "Mn"),   // ⁵⁵Mn
        (26, 30, "Fe"),   // ⁵⁶Fe
        (27, 32, "Co"),   // ⁵⁹Co
        (28, 30, "Ni"),   // ⁵⁸Ni
        (29, 34, "Cu"),   // ⁶³Cu
        (30, 34, "Zn"),   // ⁶⁴Zn
        (31, 38, "Ga"),   // ⁶⁹Ga
        (32, 42, "Ge"),   // ⁷⁴Ge
        (33, 42, "As"),   // ⁷⁵As
        (34, 46, "Se"),   // ⁸⁰Se
        (35, 44, "Br"),   // ⁷⁹Br
        (36, 48, "Kr"),   // ⁸⁴Kr
        (37, 48, "Rb"),   // ⁸⁵Rb
        (38, 50, "Sr"),   // ⁸⁸Sr
        (39, 50, "Y"),   // ⁸⁹Y
        (40, 52, "Zr"),   // ⁹²Zr
        (41, 52, "Nb"),   // ⁹³Nb
        (42, 54, "Mo"),   // ⁹⁶Mo
        (44, 58, "Ru"),   // ¹⁰²Ru
        (46, 60, "Pd"),   // ¹⁰⁶Pd
        (50, 70, "Sn"),   // ¹²⁰Sn
        (56, 82, "Ba"),   // ¹³⁸Ba
        (74, 110, "W"),   // ¹⁸⁴W
        (78, 117, "Pt"),   // ¹⁹⁵Pt
        (79, 118, "Au"),   // ¹⁹⁷Au
        (82, 126, "Pb"),   // ²⁰⁸Pb
        (90, 142, "Th"),   // ²³²Th
        (92, 146, "U"),   // ²³⁸U
    ];
    let isotopes: Vec<(usize, usize, &str, f64)> = table
        .iter()
        .map(|&(z, n, sym)| {
            let m = hecke_engine::kg::ame_nuclear_mass_mev(z as u16, n as u16)
                .unwrap_or_else(|| panic!("no AME2020 row for Z={z} N={n}"));
            (z, n, sym, m)
        })
        .collect();

    println!("{{\"engine\":\"v19\",\"q0\":{:.15},\"w_s\":{:.10},\"w_d\":{:.10},\"w_a\":{:.10},\"kappa\":{:.10},\"gluon\":true}}", q0, w_s, w_d, w_a, kappa);

    eprintln!("{:>4} {:>3} {:>3} {:>10} {:>10} {:>10} {:>10} {:>8}",
        "Atom", "Z", "N", "M_const", "binding", "M_pred", "M_obs", "err%");
    eprintln!("{}", "-".repeat(62));

    let mut total_err = 0.0f64;
    let mut count = 0;

    for &(zz, nn, sym, m_obs) in &isotopes {
        let m_const = zz as f64 * *M_P_MEV + nn as f64 * *M_N_MEV + zz as f64 * *M_E_MEV;
        let binding = compute_binding(zz, nn, true);
        let m_pred = m_const + kappa * binding;

        let err = (m_pred - m_obs) / m_obs * 100.0;
        total_err += err.abs();
        count += 1;

        eprintln!("{:>4} {:>3} {:>3} {:>10.3} {:>10.4} {:>10.3} {:>10.3} {:>+7.3}%",
            sym, zz, nn, m_const, binding, m_pred, m_obs, err);

        println!("{{\"atom\":\"{}\",\"Z\":{},\"N\":{},\"M_const\":{:.6},\"binding\":{:.10},\"M_pred\":{:.6},\"M_obs\":{:.6},\"err_pct\":{:.6}}}",
            sym, zz, nn, m_const, binding, m_pred, m_obs, err);
    }

    let mae = total_err / count as f64;
    eprintln!("\nMean absolute error: {:.4}%", mae);
    println!("{{\"summary\":true,\"mae_pct\":{:.6},\"n_atoms\":{}}}", mae, count);
}
