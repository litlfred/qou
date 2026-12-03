//! Certified `2026-11-28` proton-pinned QOU constants, exact `i128` rational quantum integers,
//! Convention-D Wenzl `<= 2`-row channel weights & level energies, knot/particle registries,
//! and caller-supplied deterministic PRNGs (`SplitMix64`, `Xoshiro256StarStar`).

/// Exact 80-dps decimal string for the active proton-pinned aether parameter `q_0^{(p)}`.
pub const Q0_PROTON_80DPS_STR: &str =
    "1.10997858275138080759166909561076887987449912187357873607281424267070900516131836";

/// Active proton-pinned aether parameter `q_0^{(p)}` (`f64` IEEE-754 realization for 60 fps UI).
pub const Q0_PROTON: f64 = 1.109_978_582_751_380_8;

/// Held legacy muon-pinned value (`on_hold` per `2026-11-28` owner ruling; comparison only).
pub const Q0_MUON_ON_HOLD_80DPS_STR: &str =
    "1.10997859564273904668179512938000175270006556102901155697404577315239801412054112";

/// Held legacy muon-pinned value (`f64`, strictly for comparison readouts).
pub const Q0_MUON_ON_HOLD: f64 = 1.109_978_595_642_739;

/// Golden ratio `phi = (1 + sqrt(5)) / 2`.
pub const GOLDEN_PHI: f64 = 1.618_033_988_749_895;

/// Golden-ratio square `phi^2 = (3 + sqrt(5)) / 2` (`d_H(phi^2) = 1` crossover).
pub const GOLDEN_PHI_SQ: f64 = 2.618_033_988_749_895;

/// Quantum Planck parameter `hbar_q = 1 - 1 / q_0^{(p)}`.
pub const HBAR_Q0_PROTON: f64 = 0.099_081_716_044_164_73;

/// Hecke step `h_A = q_0^{(p)} - 1 / q_0^{(p)}`.
pub const HECKE_H_Q0_PROTON: f64 = 0.209_060_298_795_545_55;

/// Convention-D `SU(2)` / Temperley-Lieb Markov weight `z_D = q_0^3 / (q_0^2 + 1)`.
pub const MARKOV_Z_Q0_PROTON: f64 = 0.612_688_037_146_465_3;

/// Catalan's constant `G = Cl_2(pi / 2)`.
pub const CATALAN_G: f64 = 0.915_965_594_177_219;

/// Hyperbolic volume of the figure-eight knot complement `Vol(4_1) = 2 Cl_2(pi / 3)`.
pub const VOL_FIGURE_EIGHT_4_1: f64 = 2.029_883_212_819_307_2;

/// Hyperbolic volume of the three-twist knot complement `Vol(5_2)`.
pub const VOL_THREE_TWIST_5_2: f64 = 2.828_122_088_330_783;

/// Hyperbolic volume of the Whitehead link complement `Vol(5^2_1) = 4 G_Catalan` (`tau` closure).
pub const VOL_WHITEHEAD_5_2_1: f64 = 3.663_862_376_708_876;

/// Hyperbolic volume of the Borromean rings complement `Vol(B_3) = 8 G_Catalan` (`p, n` core).
pub const VOL_BORROMEAN_B3: f64 = 7.327_724_753_417_752;

/// Closure union braid-axis volume for `mu = sigma_0^4 sigma_1^{-1}` (`T(2,4)`).
pub const VOL_MUON_BRAID_AXIS: f64 = 6.354_586_557_200_652;

/// Closure union braid-axis volume for `tau = sigma_0^2 sigma_1^{-1} sigma_0 sigma_1^{-1}` (`5^2_1`).
pub const VOL_TAU_BRAID_AXIS: f64 = 9.503_404_088_120_31;

/// QOU 1-loop Bring-Schwinger Form-B inverse fine-structure constant `alpha_EM^{-1}(q_0^{(p)})`.
pub const ALPHA_EM_INV_FORM_B: f64 = 137.035_999_126_951;

/// Calibration Input 1 (`CAL-1`): CODATA-2022 electron rest mass [MeV].
pub const M_E_MEV: f64 = 0.510_998_950_69;

/// Calibration Input 2 (`q_0` anchor): CODATA-2022 proton rest mass [MeV].
pub const M_P_MEV: f64 = 938.272_089_43;

/// CODATA-2022 neutron rest mass [MeV].
pub const M_N_EXP_MEV: f64 = 939.565_421_94;

/// QOU conditional neutron rest mass `m_p + m_e + Q_beta^base` [MeV] at `q_0^{(p)}`.
pub const M_N_QOU_COND_MEV: f64 = 939.108_522_31;

/// Calibration Input 3 (`CAL-3` proxy): PDG-2024 charged-pion rest mass [MeV].
pub const M_PI_PM_MEV: f64 = 139.570_39;

/// Proton-pinned forward muon mass `m_e * Vol(4_1) / hbar_{q_0}^2` [MeV].
pub const M_MU_QOU_MEV: f64 = 105.658_397_810_6;

/// Conditional Koide (`Q = 2/3`) tau mass [MeV] at `q_0^{(p)}`.
pub const M_TAU_KOIDE_MEV: f64 = 1_776.969_383_1;

/// Atomic mass unit energy equivalent `1 u` [MeV].
pub const AMU_MEV: f64 = 931.494_103_72;

/// Conversion constant `hbar * c` [MeV * fm] (CODATA-2022).
pub const HBAR_C_MEV_FM: f64 = 197.326_980_459_302_5;

/// Conversion constant `h * c` [MeV * pm] (`2 * pi * hbar * c * 1e-3`).
pub const HC_MEV_PM: f64 = 1.239_841_984_332_002_6;

/// Conversion constant `h * c` [eV * m] (`1.2398419843320026e-6`).
pub const HC_EV_M: f64 = 1.239_841_984_332_002_6e-6;

/// Speed of light in vacuum `c` [m / s].
pub const C_LIGHT_M_PER_S: f64 = 299_792_458.0;

/// Charged-pion reduced Compton / Yukawa range `r_pi = hbar * c / m_{pi+-}` [fm].
pub const R_PI_YUKAWA_FM: f64 = HBAR_C_MEV_FM / M_PI_PM_MEV;

/// Electron reduced Compton wavelength `lambda_bar_{C,e} = hbar * c / m_e` [fm].
pub const LAMBDA_BAR_CE_FM: f64 = HBAR_C_MEV_FM / M_E_MEV;

/// Parameter-free FCC nuclear Wigner-Seitz contact radius constant `r_0^{FCC}` [fm].
pub const R0_FCC_FM: f64 = 1.172_125_842_853_196;

/// Order-zero nuclear energy scale `E_0 = m_e / (q_0 (q_0 - 1))` [MeV].
pub const E0_NUCLEAR_MEV: f64 = 4.185_981_363_294_476;

/// Tower-resummed nuclear energy scale `E_0^{tower} = E_0 / (1 - hbar_{q_0}^2)` [MeV].
pub const E0_TOWER_MEV: f64 = 4.227_483_355_629_031;

/// Borromean-Catalan binding scale `alpha_bind = m_e * 8 G` [MeV].
pub const ALPHA_BIND_CATALAN_MEV: f64 = M_E_MEV * VOL_BORROMEAN_B3;

/// Which `q_0` anchor is queried.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum AnchorMode {
    /// Active `2026-11-28` proton-ratio pin (`m_p / m_e`).
    ProtonActive,
    /// Historical muon-ratio pin (`Vol(4_1) / hbar_q^2`, on hold for comparison only).
    MuonOnHoldComparison,
}

impl AnchorMode {
    #[inline]
    pub const fn q0(self) -> f64 {
        match self {
            Self::ProtonActive => Q0_PROTON,
            Self::MuonOnHoldComparison => Q0_MUON_ON_HOLD,
        }
    }

    #[inline]
    pub const fn q0_exact_str(self) -> &'static str {
        match self {
            Self::ProtonActive => Q0_PROTON_80DPS_STR,
            Self::MuonOnHoldComparison => Q0_MUON_ON_HOLD_80DPS_STR,
        }
    }
}

/// Quantum Planck constant `hbar_q = 1 - 1 / q`.
#[inline]
pub fn hbar_q(q: f64) -> f64 {
    if (q - 1.0).abs() < 1e-15 {
        0.0
    } else {
        1.0 - 1.0 / q
    }
}

/// Hecke step `h = q - 1 / q`.
#[inline]
pub fn hecke_h(q: f64) -> f64 {
    if (q - 1.0).abs() < 1e-15 {
        0.0
    } else {
        q - 1.0 / q
    }
}

/// Convention-D Markov trace weight `z_D = q^3 / (q^2 + 1)`.
///
/// lean-ref: qou:QOU.MathlibExt.MarkovBondRule.markovZ computes
#[inline]
pub fn markov_z_d(q: f64) -> f64 {
    let q2 = q * q;
    (q2 * q) / (q2 + 1.0)
}

/// Balanced real quantum integer `[n]_q = (q^n - q^{-n}) / (q - q^{-1})`, continuous at `q = 1`.
#[inline]
pub fn q_int_f64(n: i32, q: f64) -> f64 {
    if n == 0 {
        return 0.0;
    }
    if (q - 1.0).abs() < 1e-9 {
        return f64::from(n);
    }
    let qn = q.powi(n);
    let qn_inv = q.powi(-n);
    (qn - qn_inv) / (q - 1.0 / q)
}

#[inline]
const fn gcd_u128(mut a: u128, mut b: u128) -> u128 {
    while b != 0 {
        let r = a % b;
        a = b;
        b = r;
    }
    a
}

#[inline]
fn checked_pow_i128(base: i128, exp: u32) -> Option<i128> {
    let mut acc: i128 = 1;
    for _ in 0..exp {
        acc = acc.checked_mul(base)?;
    }
    Some(acc)
}

/// Exact reduced rational balanced quantum integer `[n]_q` at `q = q_num / q_den`
/// using pure `i128` integer arithmetic (`0` external crates).
///
/// For `n >= 1`, `[n]_{a/b} = (a^{2n} - b^{2n}) / ((a^2 - b^2) a^{n-1} b^{n-1})`.
pub fn q_int_rational(n: i32, q_num: i64, q_den: i64) -> Result<String, String> {
    if q_den == 0 {
        return Err("q_den must be non-zero".to_string());
    }
    if q_num == 0 {
        return Err("q_num must be non-zero".to_string());
    }
    if n == 0 {
        return Ok("0".to_string());
    }
    if q_num == q_den {
        return Ok(n.to_string());
    }
    if q_num == -q_den {
        let sign = if n.unsigned_abs().is_multiple_of(2) { -1 } else { 1 };
        let val = i64::from(n) * sign;
        return Ok(val.to_string());
    }
    let k = n.unsigned_abs();
    let sign_n: i128 = if n < 0 { -1 } else { 1 };
    let a = i128::from(q_num);
    let b = i128::from(q_den);
    let a2 = a.checked_mul(a).ok_or("i128 overflow in a^2")?;
    let b2 = b.checked_mul(b).ok_or("i128 overflow in b^2")?;
    let ak2 = checked_pow_i128(a2, k).ok_or("i128 overflow in a^{2n}")?;
    let bk2 = checked_pow_i128(b2, k).ok_or("i128 overflow in b^{2n}")?;
    let ab_km1 = checked_pow_i128(
        a.checked_mul(b).ok_or("i128 overflow in a*b")?,
        k - 1,
    )
    .ok_or("i128 overflow in (ab)^{n-1}")?;

    let mut numer = sign_n
        .checked_mul(ak2.checked_sub(bk2).ok_or("i128 overflow")?)
        .ok_or("i128 overflow")?;
    let mut denom = a2
        .checked_sub(b2)
        .ok_or("i128 overflow")?
        .checked_mul(ab_km1)
        .ok_or("i128 overflow in denominator")?;

    if denom < 0 {
        numer = -numer;
        denom = -denom;
    }
    let g = gcd_u128(numer.unsigned_abs(), denom.unsigned_abs()).max(1) as i128;
    numer /= g;
    denom /= g;
    if denom == 1 {
        Ok(numer.to_string())
    } else {
        Ok(format!("{numer}/{denom}"))
    }
}

/// Convention-D Wenzl/Schur–Weyl level data on `H_n(q)` (`markov_trace_gibbs_dynamics_probe.py`).
///
/// Under Convention D (`z_D = q^3 / (q^2 + 1)`, `Q = q^2`, `Q^r = Q^2` so `r = 2`), every partition
/// with `>= 3` rows has `y_lambda = 0` (`is_annihilated = true`, `energy_mev = None`), whereas
/// restricted to its `<= 2`-row support `E_lambda = -E_0 ln y_lambda` is finite and positive.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct WenzlChannelLevel {
    pub partition: Vec<usize>,
    pub specht_dim: u64,
    pub y_lambda: f64,
    pub probability_p_lambda: f64,
    pub is_annihilated: bool,
    pub energy_mev: Option<f64>,
}

fn generate_partitions(n: usize) -> Vec<Vec<usize>> {
    fn rec(rem: usize, max_part: usize, cur: &mut Vec<usize>, out: &mut Vec<Vec<usize>>) {
        if rem == 0 {
            out.push(cur.clone());
            return;
        }
        for k in (1..=rem.min(max_part)).rev() {
            cur.push(k);
            rec(rem - k, k, cur, out);
            cur.pop();
        }
    }
    let mut out = Vec::new();
    let mut cur = Vec::new();
    rec(n, n, &mut cur, &mut out);
    out
}

fn hooks_and_contents(lam: &[usize]) -> (Vec<usize>, Vec<i32>) {
    let rows = lam.len();
    let mut hs = Vec::new();
    let mut cs = Vec::new();
    for (i, &row_len) in lam.iter().enumerate() {
        for j in 0..row_len {
            let arm = row_len - j - 1;
            let leg = lam[(i + 1)..rows].iter().filter(|&&r| r > j).count();
            hs.push(arm + leg + 1);
            cs.push((j as i32) - (i as i32));
        }
    }
    (hs, cs)
}

fn specht_dimension(n: usize, hooks: &[usize]) -> u64 {
    let mut num: u128 = 1;
    for k in 2..=n {
        num *= k as u128;
    }
    let mut den: u128 = 1;
    for &h in hooks {
        den *= h as u128;
    }
    (num / den.max(1)) as u64
}

/// Compute the complete Convention-D Wenzl partition spectrum on `H_n(q)` (`1 <= n <= 12`).
///
/// Matches `computations/schur_principal_mpmath.py` and `computations/probes/markov_trace_gibbs_dynamics_probe.py`:
/// - `sum_lambda specht_dim(lambda) * y_lambda = 1`
/// - `y_lambda == 0` iff `lambda.len() >= 3` (at `n = 6`, `7` of `11` blocks are annihilated)
/// - on the `<= 2`-row support, `E_lambda = -E_0 ln(y_lambda)` [MeV].
pub fn wenzl_partition_spectrum(n: usize, q: f64, e0_mev: f64) -> Vec<WenzlChannelLevel> {
    let n_clamped = n.clamp(1, 12);
    let shapes = generate_partitions(n_clamped);
    let q_big = (q * q).max(1e-9);
    let qr = q_big * q_big; // Convention D: r = 2 exactly (`Q^r = Q^2 = q^4`)

    let mut raw: Vec<(Vec<usize>, u64, f64)> = Vec::with_capacity(shapes.len());
    let mut z_norm = 0.0_f64;

    for lam in shapes {
        let (hs, cs) = hooks_and_contents(&lam);
        let d_lam = specht_dimension(n_clamped, &hs);
        if lam.len() >= 3 {
            raw.push((lam, d_lam, 0.0));
            continue;
        }
        let n_stat: i32 = lam
            .iter()
            .enumerate()
            .map(|(i, &l)| (i as i32) * (l as i32))
            .sum();
        let s_val = if (q_big - 1.0).abs() < 1e-9 {
            // Smooth q -> 1 limit of s_lambda(1, Q) = prod (2 + c) / h:
            let mut prod = 1.0_f64;
            for (&h, &c) in hs.iter().zip(cs.iter()) {
                prod *= f64::from(2 + c) / (h as f64);
            }
            prod
        } else {
            let mut num = 1.0_f64;
            let mut den = 1.0_f64;
            for (&h, &c) in hs.iter().zip(cs.iter()) {
                num *= 1.0 - qr * q_big.powi(c);
                den *= 1.0 - q_big.powi(h as i32);
            }
            q_big.powi(n_stat) * (num / den)
        };
        z_norm += s_val * (d_lam as f64);
        raw.push((lam, d_lam, s_val));
    }

    let z_safe = z_norm.max(1e-30);
    raw.into_iter()
        .map(|(lam, d_lam, s_val)| {
            let is_ann = lam.len() >= 3 || s_val <= 0.0;
            let y_lam = if is_ann { 0.0 } else { s_val / z_safe };
            let p_lam = y_lam * (d_lam as f64);
            let energy_mev = if !is_ann && y_lam > 0.0 {
                Some(-e0_mev * y_lam.ln())
            } else {
                None
            };
            WenzlChannelLevel {
                partition: lam,
                specht_dim: d_lam,
                y_lambda: y_lam,
                probability_p_lambda: p_lam,
                is_annihilated: is_ann,
                energy_mev,
            }
        })
        .collect()
}

/// Canonical knot / link carrier registry for interactive visualizers (`simulators/q_double_slit.html`
/// and `viz-double-slit` / `viz-particle-network`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum KnotCarrier {
    Unknot0_1,
    Hopf2_2_1,
    Trefoil3_1,
    FigureEight4_1,
    Solomon4_2_1,
    ThreeTwist5_2,
    Whitehead5_2_1,
    BorromeanB3,
    TetrahedralK4,
    PhotonColorH3,
}

impl KnotCarrier {
    pub const fn all() -> &'static [KnotCarrier] {
        &[
            Self::Unknot0_1,
            Self::Hopf2_2_1,
            Self::Trefoil3_1,
            Self::FigureEight4_1,
            Self::Solomon4_2_1,
            Self::ThreeTwist5_2,
            Self::Whitehead5_2_1,
            Self::BorromeanB3,
            Self::TetrahedralK4,
            Self::PhotonColorH3,
        ]
    }

    pub fn from_slug(slug: &str) -> Option<Self> {
        match slug.trim().to_ascii_lowercase().as_str() {
            "0_1" | "unknot" => Some(Self::Unknot0_1),
            "2^2_1" | "2_2_1" | "hopf" => Some(Self::Hopf2_2_1),
            "3_1" | "trefoil" => Some(Self::Trefoil3_1),
            "4_1" | "figure_eight" | "figure-eight" => Some(Self::FigureEight4_1),
            "4^2_1" | "4_2_1" | "solomon" => Some(Self::Solomon4_2_1),
            "5_2" | "three_twist" => Some(Self::ThreeTwist5_2),
            "5^2_1" | "5_2_1" | "whitehead" => Some(Self::Whitehead5_2_1),
            "b_3" | "b3" | "6^3_2" | "borromean" => Some(Self::BorromeanB3),
            "k_4" | "k4" => Some(Self::TetrahedralK4),
            "gamma" | "photon" | "h3" => Some(Self::PhotonColorH3),
            _ => None,
        }
    }

    pub const fn topology(self) -> BraidLinkTopology {
        match self {
            Self::Unknot0_1 => BraidLinkTopology {
                tag: "0_1",
                braid_word: "σ₀σ₁ ∈ B₃ (trivial knot closure)",
                components: 1,
                crossings: 0,
                linking_number: 0,
                closure_volume: 0.0,
                effective_torsion_volume: 0.0,
            },
            Self::Hopf2_2_1 => BraidLinkTopology {
                tag: "2^2_1",
                braid_word: "σ₀σ₁σ₀ = Δ₃ ∈ B₃ (Hopf T(2,2))",
                components: 2,
                crossings: 2,
                linking_number: 1,
                closure_volume: 0.0,
                effective_torsion_volume: VOL_FIGURE_EIGHT_4_1,
            },
            Self::Trefoil3_1 => BraidLinkTopology {
                tag: "3_1",
                braid_word: "σ₀³σ₁ ∈ B₃ (Trefoil T(2,3), torus Vol=0)",
                components: 1,
                crossings: 3,
                linking_number: 0,
                closure_volume: 0.0,
                effective_torsion_volume: 0.0,
            },
            Self::FigureEight4_1 => BraidLinkTopology {
                tag: "4_1",
                braid_word: "(σ₀σ₁⁻¹)² ∈ B₃ (Figure-eight 4_1)",
                components: 1,
                crossings: 4,
                linking_number: 0,
                closure_volume: VOL_FIGURE_EIGHT_4_1,
                effective_torsion_volume: VOL_FIGURE_EIGHT_4_1,
            },
            Self::Solomon4_2_1 => BraidLinkTopology {
                tag: "4^2_1",
                braid_word: "σ₀⁴σ₁⁻¹ ∈ B₃ (Solomon T(2,4))",
                components: 2,
                crossings: 4,
                linking_number: 2,
                closure_volume: 0.0,
                effective_torsion_volume: VOL_MUON_BRAID_AXIS,
            },
            Self::ThreeTwist5_2 => BraidLinkTopology {
                tag: "5_2",
                braid_word: "σ₀³σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ (Three-twist 5_2)",
                components: 1,
                crossings: 5,
                linking_number: 0,
                closure_volume: VOL_THREE_TWIST_5_2,
                effective_torsion_volume: VOL_THREE_TWIST_5_2,
            },
            Self::Whitehead5_2_1 => BraidLinkTopology {
                tag: "5^2_1",
                braid_word: "σ₀²σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ (Whitehead L5a1)",
                components: 2,
                crossings: 5,
                linking_number: 0,
                closure_volume: VOL_WHITEHEAD_5_2_1,
                effective_torsion_volume: VOL_WHITEHEAD_5_2_1,
            },
            Self::BorromeanB3 => BraidLinkTopology {
                tag: "B_3",
                braid_word: "V³ = (σ₀σ₁⁻¹)³ ∈ B₃ (Borromean 6^3_2)",
                components: 3,
                crossings: 6,
                linking_number: 0,
                closure_volume: VOL_BORROMEAN_B3,
                effective_torsion_volume: VOL_BORROMEAN_B3,
            },
            Self::TetrahedralK4 => BraidLinkTopology {
                tag: "K_4",
                braid_word: "K₄ 12-strand Tait-matched 4-cluster ∈ H₁₂(q)",
                components: 12,
                crossings: 36,
                linking_number: 0,
                closure_volume: 4.0 * VOL_BORROMEAN_B3,
                effective_torsion_volume: 4.0 * VOL_BORROMEAN_B3,
            },
            Self::PhotonColorH3 => BraidLinkTopology {
                tag: "gamma",
                braid_word: "1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ ∈ H₃(q)",
                components: 0,
                crossings: 2,
                linking_number: 0,
                closure_volume: 0.0,
                effective_torsion_volume: 0.0,
            },
        }
    }
}

/// Canonical `2026-11-28` braid / link topology metadata for a particle or cluster node.
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize))]
pub struct BraidLinkTopology {
    pub tag: &'static str,
    pub braid_word: &'static str,
    pub components: u8,
    pub crossings: u16,
    pub linking_number: i16,
    pub closure_volume: f64,
    pub effective_torsion_volume: f64,
}

/// Supported particles, nuclei, and molecules across both visualizers.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum ParticleSpecies {
    Photon,
    Electron,
    Muon,
    Tau,
    Proton,
    Neutron,
    Alpha4He,
    Carbon12,
    Gold197,
    FullereneC60,
}

/// Complete physical + topological descriptor for a [`ParticleSpecies`].
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize))]
pub struct ParticleDescriptor {
    pub species: ParticleSpecies,
    pub symbol: &'static str,
    pub name: &'static str,
    pub atomic_z: u16,
    pub mass_number_a: u16,
    pub charge_e: i16,
    pub mass_mev: f64,
    pub radius_fm: f64,
    pub knot: KnotCarrier,
    pub topology: BraidLinkTopology,
}

impl ParticleSpecies {
    pub const fn all() -> &'static [ParticleSpecies] {
        &[
            Self::Electron,
            Self::Muon,
            Self::Tau,
            Self::Proton,
            Self::Neutron,
            Self::Alpha4He,
            Self::Carbon12,
            Self::Gold197,
            Self::FullereneC60,
            Self::Photon,
        ]
    }

    pub fn from_slug(slug: &str) -> Option<Self> {
        match slug.trim().to_ascii_lowercase().as_str() {
            "photon" | "gamma" => Some(Self::Photon),
            "electron" | "e" | "e-" => Some(Self::Electron),
            "muon" | "mu" | "mu-" => Some(Self::Muon),
            "tau" | "tau-" => Some(Self::Tau),
            "proton" | "p" => Some(Self::Proton),
            "neutron" | "n" => Some(Self::Neutron),
            "alpha" | "4he" | "he4" | "alpha_4he" => Some(Self::Alpha4He),
            "c12" | "12c" | "carbon12" | "carbon_12" => Some(Self::Carbon12),
            "au197" | "197au" | "gold197" | "gold_197" => Some(Self::Gold197),
            "c60" | "fullerene" | "fullerene_c60" => Some(Self::FullereneC60),
            _ => None,
        }
    }

    /// Certified QOU / CODATA-2022 descriptor using the `2026-11-28` link ladder and Q-CLT nuclear table.
    pub fn descriptor(self) -> ParticleDescriptor {
        match self {
            Self::Photon => ParticleDescriptor {
                species: self,
                symbol: "γ",
                name: "Photon (4-term H₃ colour element)",
                atomic_z: 0,
                mass_number_a: 0,
                charge_e: 0,
                mass_mev: 0.0,
                radius_fm: 0.0,
                knot: KnotCarrier::PhotonColorH3,
                topology: KnotCarrier::PhotonColorH3.topology(),
            },
            Self::Electron => ParticleDescriptor {
                species: self,
                symbol: "e⁻",
                name: "Electron (Hopf 2-link closure)",
                atomic_z: 0,
                mass_number_a: 0,
                charge_e: -1,
                mass_mev: M_E_MEV,
                radius_fm: LAMBDA_BAR_CE_FM,
                knot: KnotCarrier::Hopf2_2_1,
                topology: KnotCarrier::Hopf2_2_1.topology(),
            },
            Self::Muon => ParticleDescriptor {
                species: self,
                symbol: "μ⁻",
                name: "Muon (Solomon T(2,4) 2-link)",
                atomic_z: 0,
                mass_number_a: 0,
                charge_e: -1,
                mass_mev: M_MU_QOU_MEV,
                radius_fm: HBAR_C_MEV_FM / M_MU_QOU_MEV,
                knot: KnotCarrier::Solomon4_2_1,
                topology: KnotCarrier::Solomon4_2_1.topology(),
            },
            Self::Tau => ParticleDescriptor {
                species: self,
                symbol: "τ⁻",
                name: "Tau lepton (Whitehead 5^2_1 2-link)",
                atomic_z: 0,
                mass_number_a: 0,
                charge_e: -1,
                mass_mev: M_TAU_KOIDE_MEV,
                radius_fm: HBAR_C_MEV_FM / M_TAU_KOIDE_MEV,
                knot: KnotCarrier::Whitehead5_2_1,
                topology: KnotCarrier::Whitehead5_2_1.topology(),
            },
            Self::Proton => ParticleDescriptor {
                species: self,
                symbol: "p",
                name: "Proton (Borromean V³ = (σ₀σ₁⁻¹)³)",
                atomic_z: 1,
                mass_number_a: 1,
                charge_e: 1,
                mass_mev: M_P_MEV,
                radius_fm: 0.840_75,
                knot: KnotCarrier::BorromeanB3,
                topology: KnotCarrier::BorromeanB3.topology(),
            },
            Self::Neutron => ParticleDescriptor {
                species: self,
                symbol: "n",
                name: "Neutron (Borromean V³ = (σ₀σ₁⁻¹)³)",
                atomic_z: 0,
                mass_number_a: 1,
                charge_e: 0,
                mass_mev: M_N_QOU_COND_MEV,
                radius_fm: 0.840_75,
                knot: KnotCarrier::BorromeanB3,
                topology: KnotCarrier::BorromeanB3.topology(),
            },
            Self::Alpha4He => ParticleDescriptor {
                species: self,
                symbol: "⁴He",
                name: "Alpha particle (K₄ tetrahedral cluster)",
                atomic_z: 2,
                mass_number_a: 4,
                charge_e: 2,
                mass_mev: 3_725.432_2,
                radius_fm: R0_FCC_FM * 4.0_f64.cbrt(),
                knot: KnotCarrier::TetrahedralK4,
                topology: KnotCarrier::TetrahedralK4.topology(),
            },
            Self::Carbon12 => ParticleDescriptor {
                species: self,
                symbol: "¹²C",
                name: "Carbon-12 nuclide (ACCURACY.md Table 3.1c)",
                atomic_z: 6,
                mass_number_a: 12,
                charge_e: 6,
                mass_mev: 11_238.371_2,
                radius_fm: R0_FCC_FM * 12.0_f64.cbrt(),
                knot: KnotCarrier::BorromeanB3,
                topology: BraidLinkTopology {
                    tag: "C_12",
                    braid_word: "H₃₆(q₀) 3α nuclear cluster",
                    components: 36,
                    crossings: 108,
                    linking_number: 0,
                    closure_volume: 12.0 * VOL_BORROMEAN_B3,
                    effective_torsion_volume: 12.0 * VOL_BORROMEAN_B3,
                },
            },
            Self::Gold197 => ParticleDescriptor {
                species: self,
                symbol: "¹⁹⁷Au",
                name: "Gold-197 slit-coating atom",
                atomic_z: 79,
                mass_number_a: 197,
                charge_e: 79,
                mass_mev: 197.0 * AMU_MEV,
                radius_fm: R0_FCC_FM * 197.0_f64.cbrt(),
                knot: KnotCarrier::BorromeanB3,
                topology: BraidLinkTopology {
                    tag: "Au_197",
                    braid_word: "H₅₉₁(q₀) heavy FCC wall nuclide",
                    components: 3,
                    crossings: 591,
                    linking_number: 0,
                    closure_volume: 197.0 * VOL_BORROMEAN_B3,
                    effective_torsion_volume: 24.0 * VOL_BORROMEAN_B3,
                },
            },
            Self::FullereneC60 => ParticleDescriptor {
                species: self,
                symbol: "C₆₀",
                name: "Buckminsterfullerene molecule (Arndt et al. 1999)",
                atomic_z: 360,
                mass_number_a: 720,
                charge_e: 0,
                mass_mev: 60.0 * 11_238.371_2,
                radius_fm: 355_000.0,
                knot: KnotCarrier::BorromeanB3,
                topology: BraidLinkTopology {
                    tag: "C_60",
                    braid_word: "60 × ¹²C truncated-icosahedral molecular braid",
                    components: 60,
                    crossings: 6480,
                    linking_number: 0,
                    closure_volume: 60.0 * 12.0 * VOL_BORROMEAN_B3,
                    effective_torsion_volume: 60.0 * VOL_BORROMEAN_B3,
                },
            },
        }
    }

    /// Relativistic de Broglie wavelength `lambda_dB` strictly in SI meters [m] for `e_kin_ev` [eV].
    /// For a massless photon, `e_kin_ev` is photon energy `E_gamma` [eV] (`hc / E_gamma`).
    pub fn de_broglie_wavelength_m(self, e_kin_ev: f64) -> f64 {
        self.de_broglie_wavelength_pm(e_kin_ev) * 1e-12
    }

    /// Relativistic de Broglie wavelength `lambda_dB` [pm] for kinetic energy `e_kin_ev` [eV].
    pub fn de_broglie_wavelength_pm(self, e_kin_ev: f64) -> f64 {
        let e_mev = (e_kin_ev.max(1e-9)) * 1e-6;
        let m_mev = self.descriptor().mass_mev;
        if m_mev <= 0.0 {
            return HC_MEV_PM / e_mev;
        }
        let pc_mev = (e_mev * (e_mev + 2.0 * m_mev)).sqrt();
        HC_MEV_PM / pc_mev
    }
}

/// Serializable summary of certified QOU visualizer constants.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize))]
pub struct QouConstantsSummary {
    pub q0_anchor: &'static str,
    pub q0_proton_80dps: &'static str,
    pub q0_proton: f64,
    pub q0_muon_on_hold_80dps: &'static str,
    pub q0_muon_on_hold: f64,
    pub hbar_q0: f64,
    pub hecke_h_q0: f64,
    pub markov_z_q0: f64,
    pub vol_4_1: f64,
    pub vol_5_2: f64,
    pub vol_whitehead_5_2_1: f64,
    pub vol_borromean_b3: f64,
    pub alpha_em_inv_form_b: f64,
    pub m_e_mev: f64,
    pub m_p_mev: f64,
    pub m_pi_pm_mev: f64,
    pub e0_nuclear_mev: f64,
    pub r_pi_yukawa_fm: f64,
    pub lambda_bar_ce_fm: f64,
    pub r0_fcc_fm: f64,
}

impl Default for QouConstantsSummary {
    fn default() -> Self {
        Self {
            q0_anchor: "proton",
            q0_proton_80dps: Q0_PROTON_80DPS_STR,
            q0_proton: Q0_PROTON,
            q0_muon_on_hold_80dps: Q0_MUON_ON_HOLD_80DPS_STR,
            q0_muon_on_hold: Q0_MUON_ON_HOLD,
            hbar_q0: HBAR_Q0_PROTON,
            hecke_h_q0: HECKE_H_Q0_PROTON,
            markov_z_q0: MARKOV_Z_Q0_PROTON,
            vol_4_1: VOL_FIGURE_EIGHT_4_1,
            vol_5_2: VOL_THREE_TWIST_5_2,
            vol_whitehead_5_2_1: VOL_WHITEHEAD_5_2_1,
            vol_borromean_b3: VOL_BORROMEAN_B3,
            alpha_em_inv_form_b: ALPHA_EM_INV_FORM_B,
            m_e_mev: M_E_MEV,
            m_p_mev: M_P_MEV,
            m_pi_pm_mev: M_PI_PM_MEV,
            e0_nuclear_mev: E0_NUCLEAR_MEV,
            r_pi_yukawa_fm: R_PI_YUKAWA_FM,
            lambda_bar_ce_fm: LAMBDA_BAR_CE_FM,
            r0_fcc_fm: R0_FCC_FM,
        }
    }
}

/// Caller-supplied deterministic `SplitMix64` PRNG (`0` global state, `0` external crates).
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct SplitMix64 {
    state: u64,
}

impl SplitMix64 {
    pub const fn new(seed: u64) -> Self {
        Self {
            state: if seed == 0 {
                0x9E37_79B9_7F4A_7C15
            } else {
                seed
            },
        }
    }

    #[inline]
    pub fn next_u64(&mut self) -> u64 {
        self.state = self.state.wrapping_add(0x9E37_79B9_7F4A_7C15);
        let mut z = self.state;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
        z ^ (z >> 31)
    }

    /// Uniform IEEE-754 double in `[0, 1)`.
    #[inline]
    pub fn next_f64(&mut self) -> f64 {
        const SCALE: f64 = 1.0 / ((1u64 << 53) as f64);
        ((self.next_u64() >> 11) as f64) * SCALE
    }
}

/// Caller-supplied deterministic `Xoshiro256**` PRNG seeded via [`SplitMix64`].
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct Xoshiro256StarStar {
    s: [u64; 4],
}

impl Xoshiro256StarStar {
    pub fn from_seed(seed: u64) -> Self {
        let mut sm = SplitMix64::new(seed);
        Self {
            s: [sm.next_u64(), sm.next_u64(), sm.next_u64(), sm.next_u64()],
        }
    }

    #[inline]
    pub fn next_u64(&mut self) -> u64 {
        let result = self.s[1].wrapping_mul(5).rotate_left(7).wrapping_mul(9);
        let t = self.s[1] << 17;
        self.s[2] ^= self.s[0];
        self.s[3] ^= self.s[1];
        self.s[1] ^= self.s[2];
        self.s[0] ^= self.s[3];
        self.s[2] ^= t;
        self.s[3] = self.s[3].rotate_left(45);
        result
    }

    /// Uniform IEEE-754 double in `[0, 1)`.
    #[inline]
    pub fn next_f64(&mut self) -> f64 {
        const SCALE: f64 = 1.0 / ((1u64 << 53) as f64);
        ((self.next_u64() >> 11) as f64) * SCALE
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn exact_i128_quantum_integer_matches_closed_forms() {
        assert_eq!(q_int_rational(0, 3, 2).unwrap(), "0");
        assert_eq!(q_int_rational(1, 3, 2).unwrap(), "1");
        assert_eq!(q_int_rational(2, 2, 1).unwrap(), "5/2");
        assert_eq!(q_int_rational(3, 2, 1).unwrap(), "21/4");
        assert_eq!(q_int_rational(-2, 2, 1).unwrap(), "-5/2");
        assert_eq!(q_int_rational(4, 1, 1).unwrap(), "4");
    }

    #[test]
    fn wenzl_convention_d_annihilates_three_row_blocks_and_normalizes_to_one() {
        let spec6 = wenzl_partition_spectrum(6, Q0_PROTON, E0_NUCLEAR_MEV);
        assert_eq!(spec6.len(), 11);
        let annihilated = spec6.iter().filter(|r| r.is_annihilated).count();
        assert_eq!(annihilated, 7, "n=6 must annihilate exactly 7 of 11 blocks");
        let total_prob: f64 = spec6.iter().map(|r| r.probability_p_lambda).sum();
        assert!(
            (total_prob - 1.0).abs() < 1e-13,
            "tr_M(1) = sum d_lambda y_lambda must equal 1, got {total_prob}"
        );
        for row in &spec6 {
            assert_eq!(row.partition.len() >= 3, row.is_annihilated);
            if !row.is_annihilated {
                assert!(row.energy_mev.unwrap() > 0.0);
            }
        }
    }
}
