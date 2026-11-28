//! Controlled QOU Double-Slit Interferometry Library (`double_slit`).
//!
//! Strictly converts all physical lengths (`nm`, `pm`, `fm`, `m`) into SI meters (`m`)
//! inside [`SlitGeometry`] and [`BeamSpec`], structurally eliminating `nm`/`pm` `1000x`
//! unit mismatches (`a = 50 nm`, `d = 280 nm`, `lambda_dB^rel = 50.05394 pm` ->
//! `Delta_theta_1 = 0.178764 mrad`), and provides zero-allocation slice-filling kernels
//! ([`DoubleSlitModel::fill_intensity_profile`], [`DoubleSlitModel::fill_channel_profiles`]).

use std::f64::consts::PI;

use crate::constants::{
    hbar_q, q_int_f64, KnotCarrier, ParticleSpecies, SplitMix64, ALPHA_EM_INV_FORM_B, GOLDEN_PHI_SQ,
    LAMBDA_BAR_CE_FM, Q0_PROTON, R_PI_YUKAWA_FM, VOL_BORROMEAN_B3,
};

/// Verbatim 150-bin digitized Figure 3e profile (`N = 6,235` electrons at `600 eV`,
/// `a = 50 nm`, `d = 280 nm`) from Bach et al. (2013), stored as `(theta_sim_mrad, intensity)`.
/// Physical scattering angle is `theta_phys_mrad = theta_sim_mrad / 5.0` (`qou-4qxj`: `+-0.51168 mrad`).
pub const BACH_FIG3E_150_BINS: [(f64, f64); 150] = [
    (-2.5584, 0.1781), (-2.5240, 0.2756), (-2.4897, 0.2851), (-2.4554, 0.2822), (-2.4210, 0.2711),
    (-2.3867, 0.3044), (-2.3523, 0.3149), (-2.3180, 0.2994), (-2.2837, 0.2844), (-2.2493, 0.3470),
    (-2.2150, 0.4921), (-2.1806, 0.5803), (-2.1463, 0.6441), (-2.1120, 0.5930), (-2.0776, 0.6273),
    (-2.0433, 0.6457), (-2.0089, 0.7225), (-1.9746, 0.7156), (-1.9402, 0.7194), (-1.9059, 0.7298),
    (-1.8716, 0.7552), (-1.8372, 0.7663), (-1.8029, 0.7971), (-1.7685, 0.7559), (-1.7342, 0.7317),
    (-1.6999, 0.7060), (-1.6655, 0.6575), (-1.6312, 0.6152), (-1.5968, 0.5384), (-1.5625, 0.5000),
    (-1.5282, 0.4565), (-1.4938, 0.4298), (-1.4595, 0.4492), (-1.4251, 0.4302), (-1.3908, 0.4079),
    (-1.3565, 0.4324), (-1.3221, 0.5000), (-1.2878, 0.5749), (-1.2534, 0.6552), (-1.2191, 0.6870),
    (-1.1848, 0.7171), (-1.1504, 0.7629), (-1.1161, 0.8537), (-1.0817, 0.8997), (-1.0474, 0.8886),
    (-1.0130, 0.9060), (-0.9787, 0.9667), (-0.9444, 0.9952), (-0.9100, 0.9492), (-0.8757, 0.9489),
    (-0.8413, 0.9575), (-0.8070, 0.9495), (-0.7727, 0.8838), (-0.7383, 0.8006), (-0.7040, 0.7787),
    (-0.6696, 0.7521), (-0.6353, 0.7063), (-0.6010, 0.6648), (-0.5666, 0.5492), (-0.5323, 0.4962),
    (-0.4979, 0.4876), (-0.4636, 0.5206), (-0.4293, 0.5254), (-0.3949, 0.5213), (-0.3606, 0.5600),
    (-0.3262, 0.6295), (-0.2919, 0.6527), (-0.2576, 0.7054), (-0.2232, 0.8073), (-0.1889, 0.8997),
    (-0.1545, 0.9390), (-0.1202, 0.9029), (-0.0859, 0.9790), (-0.0515, 0.9632), (-0.0172, 1.0000),
    (0.0172, 0.9390),  (0.0515, 0.9708),  (0.0859, 0.9429),  (0.1202, 0.9070),  (0.1545, 0.8641),
    (0.1889, 0.8060),  (0.2232, 0.6810),  (0.2576, 0.5895),  (0.2919, 0.5537),  (0.3262, 0.5660),
    (0.3606, 0.5568),  (0.3949, 0.4594),  (0.4293, 0.4508),  (0.4636, 0.3883),  (0.4979, 0.4283),
    (0.5323, 0.3914),  (0.5666, 0.4419),  (0.6010, 0.5175),  (0.6353, 0.5851),  (0.6696, 0.6451),
    (0.7040, 0.6149),  (0.7383, 0.6089),  (0.7727, 0.6746),  (0.8070, 0.7857),  (0.8413, 0.8781),
    (0.8757, 0.8940),  (0.9100, 0.8346),  (0.9444, 0.8594),  (0.9787, 0.8048),  (1.0130, 0.8333),
    (1.0474, 0.8057),  (1.0817, 0.8165),  (1.1161, 0.8029),  (1.1504, 0.6698),  (1.1848, 0.5470),
    (1.2191, 0.4197),  (1.2534, 0.3762),  (1.2878, 0.3632),  (1.3221, 0.3225),  (1.3565, 0.3162),
    (1.3908, 0.2610),  (1.4251, 0.2368),  (1.4595, 0.2619),  (1.4938, 0.2733),  (1.5282, 0.3311),
    (1.5625, 0.2946),  (1.5968, 0.3102),  (1.6312, 0.3400),  (1.6655, 0.4070),  (1.6999, 0.4635),
    (1.7342, 0.5133),  (1.7685, 0.4860),  (1.8029, 0.4940),  (1.8372, 0.4327),  (1.8716, 0.4835),
    (1.9059, 0.4762),  (1.9402, 0.4765),  (1.9746, 0.4387),  (2.0089, 0.3683),  (2.0433, 0.3511),
    (2.0776, 0.3584),  (2.1120, 0.3924),  (2.1463, 0.3810),  (2.1806, 0.3451),  (2.2150, 0.3263),
    (2.2493, 0.2917),  (2.2837, 0.2308),  (2.3180, 0.1756),  (2.3523, 0.1349),  (2.3867, 0.1394),
    (2.4210, 0.1965),  (2.4554, 0.2381),  (2.4897, 0.2857),  (2.5240, 0.2727),  (2.5584, 0.1867),
];

/// Strongly-typed SI-meter double-slit geometry (`slit_width_m`, `slit_separation_m`, `screen_distance_m`).
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct SlitGeometry {
    /// Individual slit width `a` [m].
    pub slit_width_m: f64,
    /// Center-to-center slit separation `d` [m].
    pub slit_separation_m: f64,
    /// Slit-to-detector screen distance `L` [m].
    pub screen_distance_m: f64,
    /// Membrane wall thickness [m] (`100 nm` gold-coated SiN in Bach et al. 2013).
    pub wall_thickness_m: f64,
}

impl SlitGeometry {
    #[inline]
    pub fn from_nm(slit_width_nm: f64, slit_separation_nm: f64, screen_distance_m: f64) -> Self {
        let a_m = (slit_width_nm.max(1e-3)) * 1e-9;
        let d_m = (slit_separation_nm.max(slit_width_nm)).max(1e-3) * 1e-9;
        Self {
            slit_width_m: a_m,
            slit_separation_m: d_m,
            screen_distance_m: screen_distance_m.max(1e-6),
            wall_thickness_m: 100.0e-9,
        }
    }

    /// Bach et al. (2013) focused-ion-beam nominal geometry (`a = 50 nm`, `d = 280 nm`, `L = 0.24 m`).
    pub fn bach_2013_fib_nominal() -> Self {
        Self::from_nm(50.0, 280.0, 0.24)
    }

    /// Bach et al. (2013) SEM-measured geometry (`a = 62 nm`, `d = 272 nm`, `L = 0.24 m`).
    pub fn bach_2013_sem() -> Self {
        Self::from_nm(62.0, 272.0, 0.24)
    }

    #[inline]
    pub fn slit_width_nm(&self) -> f64 {
        self.slit_width_m * 1e9
    }

    #[inline]
    pub fn slit_separation_nm(&self) -> f64 {
        self.slit_separation_m * 1e9
    }
}

/// Incident particle or photon beam specification in SI units.
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct BeamSpec {
    pub species: ParticleSpecies,
    pub kinetic_energy_ev: f64,
    pub wavelength_override_m: Option<f64>,
    pub beam_waist_m: f64,
    pub knot_override: Option<KnotCarrier>,
}

impl BeamSpec {
    pub fn electron_600ev() -> Self {
        Self {
            species: ParticleSpecies::Electron,
            kinetic_energy_ev: 600.0,
            wavelength_override_m: None,
            beam_waist_m: 5.0e-6,
            knot_override: None,
        }
    }

    #[inline]
    pub fn wavelength_m(&self) -> f64 {
        self.wavelength_override_m
            .filter(|&v| v > 0.0)
            .unwrap_or_else(|| self.species.de_broglie_wavelength_m(self.kinetic_energy_ev))
    }

    #[inline]
    pub fn wavelength_pm(&self) -> f64 {
        self.wavelength_m() * 1e12
    }

    #[inline]
    pub fn effective_torsion_volume(&self) -> f64 {
        match self.knot_override {
            Some(k) => k.topology().effective_torsion_volume,
            None => self.species.descriptor().topology.effective_torsion_volume,
        }
    }
}

/// Continuous piezoelectric movable mask state (`mask_u in [-1, +1]`: `P_1 -> P_12 -> P_2`).
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct MaskState {
    pub mask_u: f64,
}

impl Default for MaskState {
    fn default() -> Self {
        Self { mask_u: 0.0 }
    }
}

/// Clipped SI-meter sub-intervals `(slit_1, slit_2)` under a movable mask.
pub type SlitIntervalPair = (Option<(f64, f64)>, Option<(f64, f64)>);

impl MaskState {
    /// Open aperture sub-intervals `([y1_lo, y1_hi], [y2_lo, y2_hi])` in SI meters [m].
    pub fn open_intervals_m(&self, geom: &SlitGeometry) -> SlitIntervalPair {
        let a = geom.slit_width_m.max(1e-12);
        let d = geom.slit_separation_m.max(a);
        let u = self.mask_u.clamp(-1.25, 1.25);
        let mask_half = 0.5 * (d + a);
        let mask_center = u * d;
        let m_lo = mask_center - mask_half;
        let m_hi = mask_center + mask_half;

        let clip = |center: f64| -> Option<(f64, f64)> {
            let lo = (center - 0.5 * a).max(m_lo);
            let hi = (center + 0.5 * a).min(m_hi);
            if hi - lo > 1e-18 {
                Some((lo, hi))
            } else {
                None
            }
        };
        (clip(-0.5 * d), clip(0.5 * d))
    }

    pub fn open_fractions(&self, geom: &SlitGeometry) -> (f64, f64) {
        let a = geom.slit_width_m.max(1e-12);
        let (iv1, iv2) = self.open_intervals_m(geom);
        let f1 = iv1.map_or(0.0, |(lo, hi)| ((hi - lo) / a).clamp(0.0, 1.0));
        let f2 = iv2.map_or(0.0, |(lo, hi)| ((hi - lo) / a).clamp(0.0, 1.0));
        (f1, f2)
    }
}

/// Evanescent wall decay length scale (`L1` vs `L2` in `qou-x9tm`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum WallLengthScale {
    /// `L1`: Hadronic pion-Compton Yukawa range `r_pi = 1.4138 fm`.
    L1PionYukawa,
    /// `L2`: Electron reduced Compton wavelength `lambda_bar_{C,e} = 386.16 fm`.
    L2ElectronCompton,
}

impl WallLengthScale {
    #[inline]
    pub const fn length_fm(self) -> f64 {
        match self {
            Self::L1PionYukawa => R_PI_YUKAWA_FM,
            Self::L2ElectronCompton => LAMBDA_BAR_CE_FM,
        }
    }
}

/// Evanescent wall amplitude scale (`W1` vs `W2` in `qou-x9tm`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum WallAmplitudeScale {
    /// `W1`: Saturating proton-pinned core amplitude `q_0^{(p)} - 1`.
    W1ProtonPinSaturating,
    /// `W2`: EM-vertex suppressed amplitude `(alpha_q / 4 pi) hbar_{q_0}^2`.
    W2EmVertexSuppressed,
}

impl WallAmplitudeScale {
    #[inline]
    pub fn delta_q_wall(self) -> f64 {
        let q0 = Q0_PROTON;
        match self {
            Self::W1ProtonPinSaturating => q0 - 1.0,
            Self::W2EmVertexSuppressed => {
                let hq = hbar_q(q0);
                (1.0 / (ALPHA_EM_INV_FORM_B * 4.0 * PI)) * hq * hq
            }
        }
    }
}

/// Backward-compatible combined wall-channel selector.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum WallDecayChannel {
    PionYukawaSaturating,
    ElectronComptonSaturating,
    ElectronComptonEmVertex,
}

impl WallDecayChannel {
    pub fn scales(self) -> (WallLengthScale, WallAmplitudeScale) {
        match self {
            Self::PionYukawaSaturating => (
                WallLengthScale::L1PionYukawa,
                WallAmplitudeScale::W1ProtonPinSaturating,
            ),
            Self::ElectronComptonSaturating => (
                WallLengthScale::L2ElectronCompton,
                WallAmplitudeScale::W1ProtonPinSaturating,
            ),
            Self::ElectronComptonEmVertex => (
                WallLengthScale::L2ElectronCompton,
                WallAmplitudeScale::W2EmVertexSuppressed,
            ),
        }
    }

    pub fn parameters_fm(self) -> (f64, f64) {
        let (l, w) = self.scales();
        (l.length_fm(), w.delta_q_wall())
    }
}

/// Composable interference propagation mode for [`DoubleSlitModel`].
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(tag = "kind", rename_all = "snake_case"))]
pub enum InterferenceMode {
    /// Parameter-free QOU local vacuum profile `q_local(y) -> 1` (`qou-x9tm`).
    MassiveLocalVacuum {
        length_scale: WallLengthScale,
        amplitude_scale: WallAmplitudeScale,
        reeb_coupling: f64,
    },
    /// Exploratory uniform macroscopic aether `q >= 1` (`prop:double-slit-massive-pattern`).
    MassiveUniformAether {
        q: f64,
        reeb_coupling: f64,
        wall_knot_volume: f64,
    },
    /// Cylindrical Jackson `q`-Bessel `2 J_1^{(1)}(beta; q) / beta` aperture diffraction.
    MassiveJacksonQBessel {
        q: f64,
        reeb_coupling: f64,
        wall_knot_volume: f64,
    },
    /// Photonic Mode 2: Mandelbrot main cardioid `c(q)`, rational Hausdorff dimension
    /// `d_H(q) = (2q-1)^2 / q^3`, and Hecke color-content visibility `V_color`.
    PhotonicGoldenJulia {
        q: f64,
        phi0: f64,
        phi1: f64,
        psi0: f64,
        psi1: f64,
        polarization_rad: f64,
        wall_knot_volume: f64,
    },
}

/// Flat enum tag for JSON / UI mode selectors.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum DoubleSlitMode {
    MassiveLocalVacuum,
    MassiveUniformAether,
    MassiveJacksonQBessel,
    PhotonicJulia,
}

#[inline]
pub fn sinc(x: f64) -> f64 {
    if x.abs() < 1e-12 {
        1.0 - (x * x) / 6.0
    } else {
        x.sin() / x
    }
}

/// Convergent spherical Jackson / Hahn-Exton `q`-sinc `j_0^{(q)}(x) = sum (-1)^n x^{2n} / [2n+1]_q!`.
pub fn jackson_q_sinc(x: f64, q: f64) -> f64 {
    if (q - 1.0).abs() < 1e-6 {
        return sinc(x);
    }
    let p = (1.0 / q.max(1.0)).clamp(0.25, 1.0);
    let x2 = x * x;
    let mut term = 1.0_f64;
    let mut sum = 1.0_f64;
    for n in 1..=28 {
        let k1 = q_int_f64(2 * n, p);
        let k2 = q_int_f64(2 * n + 1, p);
        term *= -x2 / (k1 * k2);
        sum += term;
        if term.abs() < 1e-15 * sum.abs().max(1e-15) {
            break;
        }
    }
    sum
}

/// Cylindrical Jackson `q`-Bessel Airy kernel `2 J_1^{(1)}(x; q) / x`, normalized to `1` at `x = 0`
/// and collapsing smoothly to `2 J_1(x) / x` at `q = 1`.
///
/// Series: `2 J_1^{(1)}(x; p) / x = sum_{k=0}^inf (-1)^k (x/2)^{2k} / ([k]_p! [k+1]_p!)`
/// evaluated at convergent Hahn-Exton base `p = 1 / max(q, 1) in (0, 1]`.
pub fn jackson_q_jinc(x: f64, q: f64) -> f64 {
    if x.abs() < 1e-12 {
        return 1.0 - (x * x) / 8.0;
    }
    let p = if (q - 1.0).abs() < 1e-7 {
        1.0
    } else {
        (1.0 / q.max(1.0)).clamp(0.25, 1.0)
    };
    let quarter_x2 = 0.25 * x * x;
    let mut term = 1.0_f64;
    let mut sum = 1.0_f64;
    for k in 1..=32 {
        let fk = if (p - 1.0).abs() < 1e-7 {
            f64::from(k)
        } else {
            q_int_f64(k, p)
        };
        let fkp1 = if (p - 1.0).abs() < 1e-7 {
            f64::from(k + 1)
        } else {
            q_int_f64(k + 1, p)
        };
        term *= -quarter_x2 / (fk * fkp1);
        sum += term;
        if term.abs() < 1e-15 * sum.abs().max(1e-15) {
            break;
        }
    }
    sum
}

/// Mandelbrot main-cardioid parameter `c(q) = (1/2) e^{2 pi i q} - (1/4) e^{4 pi i q}`
/// (`julia-set-reeb.md`).
#[inline]
pub fn mandelbrot_cardioid_c(q: f64) -> (f64, f64) {
    let a1 = 2.0 * PI * q;
    let a2 = 4.0 * PI * q;
    let re = 0.5 * a1.cos() - 0.25 * a2.cos();
    let im = 0.5 * a1.sin() - 0.25 * a2.sin();
    (re, im)
}

/// QOU rational Hausdorff dimension prediction `d_H(q) = (2q - 1)^2 / q^3`
/// (`julia-hausdorff-dimension-prediction.md`), respecting `d_H(1/q) = d_H(q)` for `q < 1`.
///
/// Exact landmarks:
/// - `d_H(1) = 1.0` (unit circle)
/// - `d_H(q_0^{(p)}) = 1.088263...`
/// - `d_H(3/2) = 32/27 = 1.185185...` (Basilica root)
/// - `d_H(phi^2) = 1.0` (Golden crossover `phi^2 = (3 + sqrt(5)) / 2`).
#[inline]
pub fn julia_hausdorff_dimension(q: f64) -> f64 {
    let q_branch = if q > 0.0 && q < 1.0 { 1.0 / q } else { q.max(1.0) };
    let q_clamped = q_branch.min(GOLDEN_PHI_SQ * 2.0);
    let num = (2.0 * q_clamped - 1.0).powi(2);
    let den = q_clamped.powi(3);
    (num / den).max(0.25)
}

/// Hecke `H_3(q)` color-content visibility `V_color = 1 - |phi_0 psi_1 - phi_1 psi_0|^2 in [0, 1]`.
#[inline]
pub fn hecke_color_visibility(phi0: f64, phi1: f64, psi0: f64, psi1: f64) -> f64 {
    let det = phi0 * psi1 - phi1 * psi0;
    (1.0 - det * det).clamp(0.0, 1.0)
}

/// Photonic Mode-2 power-law Julia diffraction envelope `I_J(beta; q) = (1 + (beta / beta_0)^2)^{-d_H(q) / 2}`
/// (`julia-set-reeb.md`: asymptotic power-law falloff `|Theta|^{-d_H(q)}` replacing Airy `|Theta|^{-2}`).
#[inline]
pub fn photonic_julia_powerlaw_envelope(beta: f64, q: f64) -> f64 {
    let d_h = julia_hausdorff_dimension(q);
    // Match central curvature scale of sinc^2(beta) ~ 1 - beta^2 / 3 near beta = 0:
    // (1 + (beta / beta_0)^2)^{-d_H / 2} ~ 1 - (d_H / (2 beta_0^2)) beta^2 => beta_0^2 = 1.5 * d_H
    let beta0_sq = (1.5 * d_h).max(0.5);
    (1.0 + (beta * beta) / beta0_sq).powf(-0.5 * d_h)
}

/// Zero-allocation inverse-iteration sampler for the balanced invariant measure `mu_J` on the
/// Julia set `J(f_q)` of `f_q(z) = z^2 + c(q)` via random preimages `z_{k+1} = +-sqrt(z_k - c(q))`.
///
/// Writes `count` `(re, im)` pairs into `out_xy` (`out_xy.len() >= 2 * count`) after a 24-step burn-in.
pub fn fill_julia_inverse_orbit(q: f64, rng: &mut SplitMix64, out_xy: &mut [f64]) -> usize {
    let count = out_xy.len() / 2;
    if count == 0 {
        return 0;
    }
    let (cr, ci) = mandelbrot_cardioid_c(q);
    // Start near repelling fixed point (1 + sqrt(1 - 4c)) / 2:
    let mut zr = 0.5_f64;
    let mut zi = 0.25_f64;

    let inv_step = |zr: f64, zi: f64, sign: f64| -> (f64, f64) {
        let wr = zr - cr;
        let wi = zi - ci;
        let r = (wr * wr + wi * wi).sqrt();
        let u = (0.5 * (r + wr).max(0.0)).sqrt();
        let v = (0.5 * (r - wr).max(0.0)).sqrt().copysign(wi);
        (sign * u, sign * v)
    };

    for _ in 0..24 {
        let s = if (rng.next_u64() & 1) == 0 { 1.0 } else { -1.0 };
        let (nr, ni) = inv_step(zr, zi, s);
        zr = nr;
        zi = ni;
    }
    for k in 0..count {
        let s = if (rng.next_u64() & 1) == 0 { 1.0 } else { -1.0 };
        let (nr, ni) = inv_step(zr, zi, s);
        zr = nr;
        zi = ni;
        out_xy[2 * k] = zr;
        out_xy[2 * k + 1] = zi;
    }
    count
}

/// Fill `out_radii_m` with secondary Huygens wavelet crest radii `r_m = (m + phase_frac) * q_eff * lambda_m`
/// up to `max_radius_m` for rendering Huygens wavefront rings emanating from each slit.
pub fn fill_huygens_wavelet_radii_m(
    wavelength_m: f64,
    q_eff: f64,
    phase_offset_rad: f64,
    max_radius_m: f64,
    out_radii_m: &mut [f64],
) -> usize {
    let lam_eff = (wavelength_m * q_eff.max(0.5)).max(1e-18);
    let frac = (phase_offset_rad / (2.0 * PI)).rem_euclid(1.0);
    let mut written = 0;
    for (m, slot) in out_radii_m.iter_mut().enumerate() {
        let r = ((m as f64) + frac) * lam_eff;
        if r > max_radius_m {
            break;
        }
        *slot = r;
        written += 1;
    }
    written
}

/// Composable, zero-allocation QOU Double-Slit Interferometry Model.
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct DoubleSlitModel {
    pub geometry: SlitGeometry,
    pub beam: BeamSpec,
    pub mask: MaskState,
    pub mode: InterferenceMode,
    pub detector_decoherence: f64,
}

impl DoubleSlitModel {
    pub fn new(
        geometry: SlitGeometry,
        beam: BeamSpec,
        mask: MaskState,
        mode: InterferenceMode,
        detector_decoherence: f64,
    ) -> Self {
        Self {
            geometry,
            beam,
            mask,
            mode,
            detector_decoherence,
        }
    }

    /// Exact analytical aperture-averaged `(<q_local - 1>_a, <(q_local - 1)^2>_a)` across slit width `a`.
    pub fn aperture_wall_grazing_averages(&self) -> (f64, f64) {
        let (ell_fm, dq_wall) = match self.mode {
            InterferenceMode::MassiveLocalVacuum {
                length_scale,
                amplitude_scale,
                ..
            } => (length_scale.length_fm(), amplitude_scale.delta_q_wall()),
            _ => (
                WallLengthScale::L2ElectronCompton.length_fm(),
                WallAmplitudeScale::W1ProtonPinSaturating.delta_q_wall(),
            ),
        };
        let a_fm = (self.geometry.slit_width_m.max(1e-12)) * 1e15; // 1 m = 1e15 fm
        let u = a_fm / ell_fm;
        let exp_neg_u = (-u).exp();
        let exp_neg_2u = (-2.0 * u).exp();
        let avg_dq = dq_wall * (2.0 * ell_fm / a_fm) * (1.0 - exp_neg_u);
        let avg_dq2 = 2.0 * avg_dq
            + dq_wall * dq_wall * ((ell_fm / a_fm) * (1.0 - exp_neg_2u) + 2.0 * exp_neg_u);
        (avg_dq, avg_dq2)
    }

    #[inline]
    pub fn effective_q(&self) -> f64 {
        match self.mode {
            InterferenceMode::MassiveLocalVacuum { .. } => {
                1.0 + self.aperture_wall_grazing_averages().0
            }
            InterferenceMode::MassiveUniformAether { q, .. }
            | InterferenceMode::MassiveJacksonQBessel { q, .. }
            | InterferenceMode::PhotonicGoldenJulia { q, .. } => q.max(0.35),
        }
    }

    #[inline]
    pub fn coherence_visibility(&self) -> f64 {
        let decoh = self.detector_decoherence.max(0.0);
        let obs_vis = (-0.5 * (decoh * 12.0).powi(2)).exp().clamp(0.0, 1.0);
        match self.mode {
            InterferenceMode::PhotonicGoldenJulia {
                phi0,
                phi1,
                psi0,
                psi1,
                ..
            } => obs_vis * hecke_color_visibility(phi0, phi1, psi0, psi1),
            _ => obs_vis,
        }
    }

    /// Complex amplitude `(re, im)` of one clipped slit sub-interval `[y_lo_m, y_hi_m]` in SI meters.
    #[inline]
    pub fn slit_amplitude_m(
        &self,
        slit_center_m: f64,
        interval_m: Option<(f64, f64)>,
        theta_rad: f64,
        lam_m: f64,
        q_eff: f64,
    ) -> (f64, f64) {
        let Some((y_lo, y_hi)) = interval_m else {
            return (0.0, 0.0);
        };
        let a_m = self.geometry.slit_width_m.max(1e-12);
        let width_m = y_hi - y_lo;
        if width_m <= 1e-18 {
            return (0.0, 0.0);
        }
        let frac = width_m / a_m;
        let y_mid_m = 0.5 * (y_lo + y_hi);
        let s_theta = theta_rad.sin();
        let hq = hbar_q(q_eff);

        match self.mode {
            InterferenceMode::PhotonicGoldenJulia {
                polarization_rad,
                wall_knot_volume,
                ..
            } => {
                let beta = (PI * width_m * s_theta) / lam_m;
                let env_amp = 0.5 * frac * photonic_julia_powerlaw_envelope(beta, q_eff).sqrt();
                // Exceptional-divisor color-twist phase + polarization modulation:
                let pol_shift = if slit_center_m >= 0.0 { 0.5 } else { -0.5 }
                    * (polarization_rad.cos() - polarization_rad.sin())
                    * hq
                    * wall_knot_volume
                    * 0.05;
                let k_fringe = (2.0 * PI) / (q_eff * lam_m);
                let phi = k_fringe * y_mid_m * s_theta + pol_shift;
                (env_amp * phi.cos(), env_amp * phi.sin())
            }
            InterferenceMode::MassiveJacksonQBessel {
                reeb_coupling,
                wall_knot_volume,
                ..
            } => {
                // Exact Hodge broadening in DENOMINATOR:
                // beta_q(theta) = (pi * width * sin(theta)) / (q_eff^2 * lambda_dB * [1 + hbar_q^2 * r_xi])
                let broaden = (q_eff * q_eff * (1.0 + hq * hq * reeb_coupling.max(0.0))).max(1e-9);
                let beta = (PI * width_m * s_theta) / (lam_m * broaden);
                let env_amp = 0.5 * frac * jackson_q_jinc(beta, q_eff);
                let k_fringe = (2.0 * PI) / (q_eff * lam_m);
                let delta_phi_xi = 0.04 * (wall_knot_volume + self.beam.effective_torsion_volume()) * s_theta;
                let reeb_shift = if slit_center_m >= 0.0 { 0.5 } else { -0.5 } * hq * delta_phi_xi;
                let phi = k_fringe * y_mid_m * s_theta + reeb_shift;
                (env_amp * phi.cos(), env_amp * phi.sin())
            }
            InterferenceMode::MassiveLocalVacuum { reeb_coupling, .. } => {
                let broaden = (q_eff * q_eff * (1.0 + hq * hq * reeb_coupling.max(0.0))).max(1e-9);
                let beta = (PI * width_m * s_theta) / (lam_m * broaden);
                let env_amp = 0.5 * frac * sinc(beta);
                let k_fringe = (2.0 * PI) / (q_eff * lam_m);
                let delta_phi_xi = 0.04 * (VOL_BORROMEAN_B3 + self.beam.effective_torsion_volume()) * s_theta;
                let reeb_shift = if slit_center_m >= 0.0 { 0.5 } else { -0.5 } * hq * delta_phi_xi;
                let phi = k_fringe * y_mid_m * s_theta + reeb_shift;
                (env_amp * phi.cos(), env_amp * phi.sin())
            }
            InterferenceMode::MassiveUniformAether {
                reeb_coupling,
                wall_knot_volume,
                ..
            } => {
                let broaden = (q_eff * q_eff * (1.0 + hq * hq * reeb_coupling.max(0.0))).max(1e-9);
                let beta = (PI * width_m * s_theta) / (lam_m * broaden);
                let env_amp = 0.5 * frac * sinc(beta);
                let k_fringe = (2.0 * PI) / (q_eff * lam_m);
                let delta_phi_xi = 0.04 * (wall_knot_volume + self.beam.effective_torsion_volume()) * s_theta;
                let reeb_shift = if slit_center_m >= 0.0 { 0.5 } else { -0.5 } * hq * delta_phi_xi;
                let phi = k_fringe * y_mid_m * s_theta + reeb_shift;
                (env_amp * phi.cos(), env_amp * phi.sin())
            }
        }
    }

    /// Zero-allocation slice-filling kernel writing coherent intensity `P_12(theta)` into `out_p12`.
    pub fn fill_intensity_profile(&self, thetas_rad: &[f64], out_p12: &mut [f64]) {
        assert_eq!(
            thetas_rad.len(),
            out_p12.len(),
            "thetas_rad and out_p12 must have identical length"
        );
        let lam_m = self.beam.wavelength_m();
        let d_m = self.geometry.slit_separation_m.max(self.geometry.slit_width_m);
        let q_eff = self.effective_q();
        let vis = self.coherence_visibility();
        let (iv1, iv2) = self.mask.open_intervals_m(&self.geometry);

        for (&th_rad, slot) in thetas_rad.iter().zip(out_p12.iter_mut()) {
            let (r1, i1) = self.slit_amplitude_m(-0.5 * d_m, iv1, th_rad, lam_m, q_eff);
            let (r2, i2) = self.slit_amplitude_m(0.5 * d_m, iv2, th_rad, lam_m, q_eff);
            let p1 = r1 * r1 + i1 * i1;
            let p2 = r2 * r2 + i2 * i2;
            let cross = 2.0 * (r1 * r2 + i1 * i2);
            *slot = (p1 + p2 + vis * cross).max(0.0);
        }
    }

    /// Zero-allocation slice-filling kernel writing `P_12`, `P_1`, `P_2`, and `P_1 + P_2` simultaneously.
    pub fn fill_channel_profiles(
        &self,
        thetas_rad: &[f64],
        out_p12: &mut [f64],
        out_p1: &mut [f64],
        out_p2: &mut [f64],
        out_incoherent: &mut [f64],
    ) {
        let n = thetas_rad.len();
        assert!(
            out_p12.len() == n && out_p1.len() == n && out_p2.len() == n && out_incoherent.len() == n
        );
        let lam_m = self.beam.wavelength_m();
        let d_m = self.geometry.slit_separation_m.max(self.geometry.slit_width_m);
        let q_eff = self.effective_q();
        let vis = self.coherence_visibility();
        let (iv1, iv2) = self.mask.open_intervals_m(&self.geometry);

        for idx in 0..n {
            let th_rad = thetas_rad[idx];
            let (r1, i1) = self.slit_amplitude_m(-0.5 * d_m, iv1, th_rad, lam_m, q_eff);
            let (r2, i2) = self.slit_amplitude_m(0.5 * d_m, iv2, th_rad, lam_m, q_eff);
            let p1 = r1 * r1 + i1 * i1;
            let p2 = r2 * r2 + i2 * i2;
            let incoh = p1 + p2;
            let cross = 2.0 * (r1 * r2 + i1 * i2);
            out_p1[idx] = p1;
            out_p2[idx] = p2;
            out_incoherent[idx] = incoh;
            out_p12[idx] = (incoh + vis * cross).max(0.0);
        }
    }
}

/// High-level flat configuration for JSON / CLI / WASM double-slit callers.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct DoubleSlitConfig {
    pub mode: DoubleSlitMode,
    pub species: ParticleSpecies,
    pub kinetic_energy_ev: f64,
    pub wavelength_override_pm: Option<f64>,
    pub slit_width_nm: f64,
    pub slit_separation_nm: f64,
    pub screen_distance_m: f64,
    pub mask_u: f64,
    pub exploratory_q: f64,
    pub wall_channel: WallDecayChannel,
    pub reeb_coupling: f64,
    pub detector_decoherence: f64,
    pub polarization_rad: f64,
    pub phi0: f64,
    pub phi1: f64,
    pub psi0: f64,
    pub psi1: f64,
    pub wall_knot_volume: f64,
    pub theta_max_mrad: f64,
    pub grid_points: usize,
}

impl Default for DoubleSlitConfig {
    fn default() -> Self {
        Self {
            mode: DoubleSlitMode::MassiveLocalVacuum,
            species: ParticleSpecies::Electron,
            kinetic_energy_ev: 600.0,
            wavelength_override_pm: None,
            slit_width_nm: 50.0,
            slit_separation_nm: 280.0,
            screen_distance_m: 0.24,
            mask_u: 0.0,
            exploratory_q: Q0_PROTON,
            wall_channel: WallDecayChannel::ElectronComptonSaturating,
            reeb_coupling: 0.0,
            detector_decoherence: 0.0,
            polarization_rad: 0.0,
            phi0: 1.0,
            phi1: 0.0,
            psi0: 1.0,
            psi1: 0.0,
            wall_knot_volume: VOL_BORROMEAN_B3,
            theta_max_mrad: 0.60,
            grid_points: 401,
        }
    }
}

impl DoubleSlitConfig {
    /// Convert this flat config into the composable SI-meter [`DoubleSlitModel`].
    pub fn to_model(&self) -> DoubleSlitModel {
        let geometry = SlitGeometry::from_nm(
            self.slit_width_nm,
            self.slit_separation_nm,
            self.screen_distance_m,
        );
        let beam = BeamSpec {
            species: self.species,
            kinetic_energy_ev: self.kinetic_energy_ev,
            wavelength_override_m: self.wavelength_override_pm.map(|pm| pm * 1e-12),
            beam_waist_m: 5.0e-6,
            knot_override: None,
        };
        let mask = MaskState {
            mask_u: self.mask_u,
        };
        let (length_scale, amplitude_scale) = self.wall_channel.scales();
        let mode = match self.mode {
            DoubleSlitMode::MassiveLocalVacuum => InterferenceMode::MassiveLocalVacuum {
                length_scale,
                amplitude_scale,
                reeb_coupling: self.reeb_coupling,
            },
            DoubleSlitMode::MassiveUniformAether => InterferenceMode::MassiveUniformAether {
                q: self.exploratory_q,
                reeb_coupling: self.reeb_coupling,
                wall_knot_volume: self.wall_knot_volume,
            },
            DoubleSlitMode::MassiveJacksonQBessel => InterferenceMode::MassiveJacksonQBessel {
                q: self.exploratory_q,
                reeb_coupling: self.reeb_coupling,
                wall_knot_volume: self.wall_knot_volume,
            },
            DoubleSlitMode::PhotonicJulia => InterferenceMode::PhotonicGoldenJulia {
                q: self.exploratory_q,
                phi0: self.phi0,
                phi1: self.phi1,
                psi0: self.psi0,
                psi1: self.psi1,
                polarization_rad: self.polarization_rad,
                wall_knot_volume: self.wall_knot_volume,
            },
        };
        DoubleSlitModel::new(geometry, beam, mask, mode, self.detector_decoherence)
    }

    pub fn wavelength_pm(&self) -> f64 {
        self.to_model().beam.wavelength_pm()
    }

    pub fn aperture_wall_grazing_averages(&self) -> (f64, f64) {
        self.to_model().aperture_wall_grazing_averages()
    }

    pub fn effective_q(&self) -> f64 {
        self.to_model().effective_q()
    }
}

/// Quantitative cross-check metrics against the 150-bin Bach et al. (2013) Fig. 3e dataset.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct BachComparisonMetrics {
    pub pearson_r_150_bins: f64,
    pub rms_residual_150_bins: f64,
    pub five_order_peak_rms_mrad: f64,
    pub predicted_fringe_spacing_mrad: f64,
    pub digitized_fringe_spacing_mrad: f64,
    pub predicted_m2_envelope: f64,
    pub observed_m2_mean_peak: f64,
}

/// Complete profile & diagnostics snapshot for a [`DoubleSlitConfig`].
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct DoubleSlitProfileSnapshot {
    pub theta_mrad: Vec<f64>,
    pub intensity_p12: Vec<f64>,
    pub intensity_p1: Vec<f64>,
    pub intensity_p2: Vec<f64>,
    pub intensity_incoherent_sum: Vec<f64>,
    pub intensity_fraunhofer_ref: Vec<f64>,
    pub envelope: Vec<f64>,
    pub wall_profile_y_over_a: Vec<f64>,
    pub wall_profile_q_minus_1: Vec<f64>,
    pub wavelength_pm: f64,
    pub effective_q: f64,
    pub julia_hausdorff_d_h: f64,
    pub julia_cardioid_c: [f64; 2],
    pub aperture_avg_q_minus_1: f64,
    pub slit1_open_fraction: f64,
    pub slit2_open_fraction: f64,
    pub coherence_visibility: f64,
    pub fringe_spacing_mrad: f64,
    pub envelope_halfwidth_mrad: f64,
    pub bach_metrics: BachComparisonMetrics,
}

/// Evaluate the full double-slit intensity snapshot and Bach (2013) cross-check metrics.
pub fn compute_profile(cfg: &DoubleSlitConfig) -> DoubleSlitProfileSnapshot {
    let model = cfg.to_model();
    let n_pts = cfg.grid_points.max(65);
    let theta_max_mrad = cfg.theta_max_mrad.max(0.05);
    let lam_m = model.beam.wavelength_m();
    let lam_pm = lam_m * 1e12;
    let a_m = model.geometry.slit_width_m;
    let d_m = model.geometry.slit_separation_m;
    let q_eff = model.effective_q();
    let (avg_dq, _avg_dq2) = model.aperture_wall_grazing_averages();
    let (slit1_open_fraction, slit2_open_fraction) = model.mask.open_fractions(&model.geometry);
    let coherence_visibility = model.coherence_visibility();

    let mut theta_mrad = Vec::with_capacity(n_pts);
    let mut thetas_rad = Vec::with_capacity(n_pts);
    for i in 0..n_pts {
        let frac = (i as f64) / ((n_pts - 1) as f64);
        let th_mrad = -theta_max_mrad + 2.0 * theta_max_mrad * frac;
        theta_mrad.push(th_mrad);
        thetas_rad.push(th_mrad * 1e-3);
    }

    let mut intensity_p12 = vec![0.0; n_pts];
    let mut intensity_p1 = vec![0.0; n_pts];
    let mut intensity_p2 = vec![0.0; n_pts];
    let mut intensity_incoherent_sum = vec![0.0; n_pts];
    model.fill_channel_profiles(
        &thetas_rad,
        &mut intensity_p12,
        &mut intensity_p1,
        &mut intensity_p2,
        &mut intensity_incoherent_sum,
    );

    let mut intensity_fraunhofer_ref = Vec::with_capacity(n_pts);
    let mut envelope = Vec::with_capacity(n_pts);
    let hq = hbar_q(q_eff);
    let broaden = (q_eff * q_eff * (1.0 + hq * hq * cfg.reeb_coupling.max(0.0))).max(1e-9);

    for &th_rad in &thetas_rad {
        let s_th = th_rad.sin();
        let fh_cos = ((PI * d_m * s_th) / lam_m).cos();
        let fh_sinc = sinc((PI * a_m * s_th) / lam_m);
        intensity_fraunhofer_ref.push(fh_cos * fh_cos * fh_sinc * fh_sinc);

        let env_val = match cfg.mode {
            DoubleSlitMode::PhotonicJulia => {
                let beta = (PI * a_m * s_th) / lam_m;
                photonic_julia_powerlaw_envelope(beta, q_eff)
            }
            DoubleSlitMode::MassiveJacksonQBessel => {
                let beta = (PI * a_m * s_th) / (lam_m * broaden);
                jackson_q_jinc(beta, q_eff).powi(2)
            }
            DoubleSlitMode::MassiveLocalVacuum | DoubleSlitMode::MassiveUniformAether => {
                let beta = (PI * a_m * s_th) / (lam_m * broaden);
                sinc(beta).powi(2)
            }
        };
        envelope.push(env_val);
    }

    let (ell_fm, dq_wall) = cfg.wall_channel.parameters_fm();
    let a_fm = a_m * 1e15;
    let mut wall_profile_y_over_a = Vec::with_capacity(65);
    let mut wall_profile_q_minus_1 = Vec::with_capacity(65);
    for j in 0..65 {
        let u = -0.5 + (j as f64) / 64.0;
        let dist_left_fm = (0.5 + u).max(0.0) * a_fm;
        let dist_right_fm = (0.5 - u).max(0.0) * a_fm;
        let dq_y = dq_wall * ((-dist_left_fm / ell_fm).exp() + (-dist_right_fm / ell_fm).exp());
        wall_profile_y_over_a.push(u);
        wall_profile_q_minus_1.push(dq_y);
    }

    let fringe_spacing_mrad = (q_eff * lam_m / d_m) * 1e3;
    let d_h = julia_hausdorff_dimension(q_eff);
    let (cr, ci) = mandelbrot_cardioid_c(q_eff);
    let envelope_halfwidth_mrad = match cfg.mode {
        DoubleSlitMode::PhotonicJulia => 0.5 * d_h * (lam_m / a_m) * 1e3,
        _ => broaden * (lam_m / a_m) * 1e3,
    };

    let bach_metrics = evaluate_bach2013_metrics(&model);

    DoubleSlitProfileSnapshot {
        theta_mrad,
        intensity_p12,
        intensity_p1,
        intensity_p2,
        intensity_incoherent_sum,
        intensity_fraunhofer_ref,
        envelope,
        wall_profile_y_over_a,
        wall_profile_q_minus_1,
        wavelength_pm: lam_pm,
        effective_q: q_eff,
        julia_hausdorff_d_h: d_h,
        julia_cardioid_c: [cr, ci],
        aperture_avg_q_minus_1: avg_dq,
        slit1_open_fraction,
        slit2_open_fraction,
        coherence_visibility,
        fringe_spacing_mrad,
        envelope_halfwidth_mrad,
        bach_metrics,
    }
}

/// Evaluate exact comparison metrics against the 150-bin Bach et al. (2013) Fig. 3e dataset
/// on the calibrated physical angle `theta_phys_mrad = theta_sim_mrad / 5.0` (`qou-4qxj`).
pub fn evaluate_bach2013_metrics(model: &DoubleSlitModel) -> BachComparisonMetrics {
    let mut open_model = *model;
    open_model.mask = MaskState { mask_u: 0.0 };
    open_model.detector_decoherence = 0.0;

    let n = BACH_FIG3E_150_BINS.len() as f64;
    let mut thetas_rad = [0.0_f64; 150];
    for (idx, &(ang_sim_mrad, _)) in BACH_FIG3E_150_BINS.iter().enumerate() {
        thetas_rad[idx] = (ang_sim_mrad / 5.0) * 1e-3;
    }
    let mut preds = [0.0_f64; 150];
    open_model.fill_intensity_profile(&thetas_rad, &mut preds);

    let mut sq_err = 0.0_f64;
    let mut mean_pred = 0.0_f64;
    let mut mean_obs = 0.0_f64;
    for (idx, &(_, obs_i)) in BACH_FIG3E_150_BINS.iter().enumerate() {
        sq_err += (preds[idx] - obs_i).powi(2);
        mean_pred += preds[idx];
        mean_obs += obs_i;
    }
    mean_pred /= n;
    mean_obs /= n;

    let mut cov = 0.0_f64;
    let mut vp = 0.0_f64;
    let mut vo = 0.0_f64;
    for (idx, &(_, obs_i)) in BACH_FIG3E_150_BINS.iter().enumerate() {
        let dp = preds[idx] - mean_pred;
        let d_o = obs_i - mean_obs;
        cov += dp * d_o;
        vp += dp * dp;
        vo += d_o * d_o;
    }
    let pearson_r_150_bins = if vp > 0.0 && vo > 0.0 {
        cov / (vp * vo).sqrt()
    } else {
        0.0
    };
    let rms_residual_150_bins = (sq_err / n).sqrt();

    let windows: [(i32, f64, f64); 5] = [
        (-2, -2.2, -1.5),
        (-1, -1.3, -0.6),
        (0, -0.35, 0.35),
        (1, 0.6, 1.3),
        (2, 1.5, 2.2),
    ];
    let mut peaks_phys_mrad = [0.0_f64; 5];
    let mut peaks_obs_i = [0.0_f64; 5];
    for (k, &(_m, w_lo, w_hi)) in windows.iter().enumerate() {
        let mut best_ang = 0.0;
        let mut best_val = -1.0;
        for &(ang_sim, val) in &BACH_FIG3E_150_BINS {
            if ang_sim >= w_lo && ang_sim <= w_hi && val > best_val {
                best_val = val;
                best_ang = ang_sim / 5.0;
            }
        }
        peaks_phys_mrad[k] = best_ang;
        peaks_obs_i[k] = best_val;
    }

    let q_eff = open_model.effective_q();
    let lam_m = open_model.beam.wavelength_m();
    let a_m = open_model.geometry.slit_width_m;
    let d_m = open_model.geometry.slit_separation_m;
    let predicted_fringe_spacing_mrad = (q_eff * lam_m / d_m) * 1e3;
    let digitized_fringe_spacing_mrad = (peaks_phys_mrad[4] - peaks_phys_mrad[0]) / 4.0;

    let mut peak_sq = 0.0_f64;
    for (k, &(m_ord, _, _)) in windows.iter().enumerate() {
        let pred_ang = f64::from(m_ord) * predicted_fringe_spacing_mrad;
        peak_sq += (pred_ang - peaks_phys_mrad[k]).powi(2);
    }
    let five_order_peak_rms_mrad = (peak_sq / 5.0).sqrt();

    let beta_m2 = 2.0 * PI * (a_m / d_m) / q_eff;
    let predicted_m2_envelope = sinc(beta_m2).powi(2);
    let observed_m2_mean_peak = 0.5 * (peaks_obs_i[0] + peaks_obs_i[4]);

    BachComparisonMetrics {
        pearson_r_150_bins,
        rms_residual_150_bins,
        five_order_peak_rms_mrad,
        predicted_fringe_spacing_mrad,
        digitized_fringe_spacing_mrad,
        predicted_m2_envelope,
        observed_m2_mean_peak,
    }
}

/// Stateful double-slit Monte-Carlo single-particle buildup & profile simulator.
/// Persists landed `(theta_mrad, y_norm)` hits so 60 FPS redraws never jitter vertically.
#[derive(Debug, Clone)]
pub struct DoubleSlitSimulator {
    config: DoubleSlitConfig,
    snapshot: DoubleSlitProfileSnapshot,
    cdf: Vec<f64>,
    rng: SplitMix64,
    hits_xy: Vec<f64>,
    histogram: Vec<u32>,
    total_hits: u64,
}

impl DoubleSlitSimulator {
    pub fn new(config: DoubleSlitConfig, seed: u64) -> Self {
        let snapshot = compute_profile(&config);
        let cdf = Self::build_cdf(&snapshot.intensity_p12);
        Self {
            config,
            snapshot,
            cdf,
            rng: SplitMix64::new(seed),
            hits_xy: Vec::with_capacity(16_384),
            histogram: vec![0; 150],
            total_hits: 0,
        }
    }

    fn build_cdf(weights: &[f64]) -> Vec<f64> {
        let mut cdf = Vec::with_capacity(weights.len());
        let mut acc = 0.0_f64;
        for &w in weights {
            acc += w.max(0.0);
            cdf.push(acc);
        }
        if acc > 0.0 {
            for v in &mut cdf {
                *v /= acc;
            }
        }
        cdf
    }

    pub fn config(&self) -> &DoubleSlitConfig {
        &self.config
    }

    pub fn snapshot(&self) -> &DoubleSlitProfileSnapshot {
        &self.snapshot
    }

    pub fn update_config(&mut self, config: DoubleSlitConfig, reset_hits: bool) {
        self.snapshot = compute_profile(&config);
        self.cdf = Self::build_cdf(&self.snapshot.intensity_p12);
        self.config = config;
        if reset_hits {
            self.reset_buildup();
        }
    }

    pub fn reset_buildup(&mut self) {
        self.hits_xy.clear();
        self.histogram.fill(0);
        self.total_hits = 0;
    }

    /// Sample `count` single-particle detections via inverse-CDF sampling (`0` per-frame jitter).
    pub fn sample_detections(&mut self, count: usize) -> Vec<f64> {
        let mut batch = Vec::with_capacity(2 * count);
        let n = self.cdf.len();
        if n < 2 || self.cdf[n - 1] <= 0.0 {
            return batch;
        }
        let th_min = self.snapshot.theta_mrad[0];
        let th_max = self.snapshot.theta_mrad[n - 1];
        let span = (th_max - th_min).max(1e-12);
        let n_bins = self.histogram.len();

        for _ in 0..count {
            let u = self.rng.next_f64();
            let idx = self.cdf.partition_point(|&c| c < u).min(n - 1);
            let theta = if idx > 0 {
                let c0 = self.cdf[idx - 1];
                let c1 = self.cdf[idx];
                let t = if c1 > c0 { (u - c0) / (c1 - c0) } else { 0.5 };
                self.snapshot.theta_mrad[idx - 1]
                    + t * (self.snapshot.theta_mrad[idx] - self.snapshot.theta_mrad[idx - 1])
            } else {
                self.snapshot.theta_mrad[0]
            };
            let y_norm = (self.rng.next_f64() + self.rng.next_f64() - 1.0) * 0.92;
            batch.push(theta);
            batch.push(y_norm);

            if self.hits_xy.len() < 24_000 {
                self.hits_xy.push(theta);
                self.hits_xy.push(y_norm);
            }
            let bin = (((theta - th_min) / span) * (n_bins as f64)).floor() as isize;
            if bin >= 0 && (bin as usize) < n_bins {
                self.histogram[bin as usize] += 1;
            }
            self.total_hits += 1;
        }
        batch
    }

    pub fn total_hits(&self) -> u64 {
        self.total_hits
    }

    pub fn histogram(&self) -> &[u32] {
        &self.histogram
    }

    pub fn hits_xy(&self) -> &[f64] {
        &self.hits_xy
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn bach2013_local_vacuum_reproduces_80dps_witness_benchmarks_without_unit_bug() {
        let cfg = DoubleSlitConfig::default();
        let snap = compute_profile(&cfg);

        // Relativistic 600 eV electron de Broglie wavelength = 50.05393956 pm:
        assert!((snap.wavelength_pm - 50.053_939_56).abs() < 1e-5);
        // Aperture-averaged <q_local - 1>_{a=50 nm} = 1.6987704e-6:
        assert!((snap.aperture_avg_q_minus_1 - 1.698_770_4e-6).abs() < 1e-10);
        // Fringe spacing = 0.17876437 mrad (NOT 178.6 mrad!):
        assert!((snap.fringe_spacing_mrad - 0.178_764_37).abs() < 1e-5);
        assert!((snap.bach_metrics.digitized_fringe_spacing_mrad - 0.176_855).abs() < 1e-9);
        assert!((snap.bach_metrics.predicted_m2_envelope - 0.644_809).abs() < 1e-4);

        let mut uniform_cfg = cfg.clone();
        uniform_cfg.mode = DoubleSlitMode::MassiveUniformAether;
        uniform_cfg.exploratory_q = Q0_PROTON;
        let uniform_snap = compute_profile(&uniform_cfg);
        assert!(snap.bach_metrics.five_order_peak_rms_mrad < 0.008);
        assert!(uniform_snap.bach_metrics.five_order_peak_rms_mrad > 0.028);
    }

    #[test]
    fn hodge_q_eff_squared_and_reeb_coupling_broaden_massive_envelope() {
        let mut cfg_base = DoubleSlitConfig {
            mode: DoubleSlitMode::MassiveUniformAether,
            exploratory_q: 1.0,
            reeb_coupling: 0.0,
            ..DoubleSlitConfig::default()
        };
        let s1 = compute_profile(&cfg_base);
        cfg_base.exploratory_q = Q0_PROTON;
        let s2 = compute_profile(&cfg_base);
        cfg_base.reeb_coupling = 2.0;
        let s3 = compute_profile(&cfg_base);
        assert!(s2.envelope_halfwidth_mrad > s1.envelope_halfwidth_mrad);
        assert!(s3.envelope_halfwidth_mrad > s2.envelope_halfwidth_mrad);
    }

    #[test]
    fn photonic_golden_julia_hausdorff_dimension_and_inverse_orbit_landmarks() {
        assert!((julia_hausdorff_dimension(1.0) - 1.0).abs() < 1e-14);
        assert!((julia_hausdorff_dimension(Q0_PROTON) - 1.088_291_825_909_37).abs() < 1e-12);
        assert!((julia_hausdorff_dimension(1.5) - 32.0 / 27.0).abs() < 1e-14);
        assert!((julia_hausdorff_dimension(GOLDEN_PHI_SQ) - 1.0).abs() < 1e-14);
        assert!(
            (julia_hausdorff_dimension(1.0 / GOLDEN_PHI_SQ) - julia_hausdorff_dimension(GOLDEN_PHI_SQ))
                .abs()
                < 1e-14
        );

        // At q = 1/2 -> Basilica / q=1.5 c(3/2) = -3/4:
        let (cr, ci) = mandelbrot_cardioid_c(1.5);
        assert!((cr - (-0.75)).abs() < 1e-14 && ci.abs() < 1e-14);

        let mut rng = SplitMix64::new(137);
        let mut orbit = [0.0_f64; 128];
        let n = fill_julia_inverse_orbit(Q0_PROTON, &mut rng, &mut orbit);
        assert_eq!(n, 64);
        // At q = 1, c(1) = 1/4, Julia set is bounded (|z| <= 2):
        for v in orbit {
            assert!(v.is_finite() && v.abs() <= 2.5);
        }
    }

    #[test]
    fn cylindrical_jackson_q_jinc_is_smooth_and_normalized() {
        assert!((jackson_q_jinc(0.0, Q0_PROTON) - 1.0).abs() < 1e-14);
        // Classical 2 J_1(1) / 1 = 2 * 0.4400505857449335 = 0.880101171489867:
        assert!((jackson_q_jinc(1.0, 1.0) - 0.880_101_171_489_867).abs() < 1e-13);
    }
}
