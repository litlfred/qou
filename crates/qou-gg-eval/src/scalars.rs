//! Proton-pinned `q_0^(p)` and canonical energy scales in `rug::Float` (`>= 266` bits).
//!
//! Derives `Vol(4_1) = 2 * Cl_2(pi/3)` via exact rational Bernoulli numbers `B_{2k}`
//! and solves the proton anchor identity
//! `m_p / m_e = 2 * (Vol(4_1) / hbar_q^2) * F_Bor(q) - 12`
//! via damped Newton/secant iteration in `rug::Float` at `prec_bits >= 266`.

use rug::ops::{CompleteRound, Pow};
use rug::Float;
use serde::{Deserialize, Serialize};

/// Default MPFR precision in bits (`320` bits ≈ `96.3` decimal digits, comfortably above 80 dps).
pub const DEFAULT_PREC_BITS: u32 = 320;

/// Minimum admissible MPFR precision (`266` bits ≈ `80.07` decimal digits).
pub const MIN_PREC_BITS: u32 = 266;

/// Default output decimal digits (`80` significant digits).
pub const DEFAULT_OUT_DPS: usize = 80;

/// CODATA proton-to-electron mass ratio, default edition (CAL-2 proxy).
///
/// From [`qou_constants::codata::MP_OVER_ME`], generated from the KG entry
/// [`library/codata-2022/values.json`](https://github.com/litlfred/qou/blob/main/library/codata-2022/values.json).
///
/// data-ref: qou.library.codata-2022.proton-electron-mass-ratio
/// cite: codata2022
pub const CODATA_2022_MP_OVER_ME: &str = qou_constants::codata::MP_OVER_ME.value;

/// CODATA electron mass in MeV, default edition (CAL-1).
///
/// From [`qou_constants::codata::M_E_MEV`], generated from the KG entry
/// [`library/codata-2022/values.json`](https://github.com/litlfred/qou/blob/main/library/codata-2022/values.json).
///
/// data-ref: qou.library.codata-2022.electron-mass-energy-equivalent-in-mev
/// cite: codata2022
pub const CODATA_2022_ME_MEV: &str = qou_constants::codata::M_E_MEV.value;

/// AME2020 total binding energy B(²H) in MeV (comparison boundary ONLY), with its
/// uncertainty in [`qou_constants::ame2020::B_2H_MEV`].
///
/// data-ref: qou.library.ame-2020.h-2
/// cite: ame2020
pub const AME2020_B_2H_MEV: &str = qou_constants::ame2020::B_2H_MEV.value;
/// AME2020 total binding energy B(³H) in MeV (comparison boundary ONLY).
///
/// data-ref: qou.library.ame-2020.h-3
/// cite: ame2020
pub const AME2020_B_3H_MEV: &str = qou_constants::ame2020::B_3H_MEV.value;
/// AME2020 total binding energy B(³He) in MeV (comparison boundary ONLY).
///
/// data-ref: qou.library.ame-2020.he-3
/// cite: ame2020
pub const AME2020_B_3HE_MEV: &str = qou_constants::ame2020::B_3HE_MEV.value;
/// AME2020 total binding energy B(⁴He) in MeV (comparison boundary ONLY).
///
/// data-ref: qou.library.ame-2020.he-4
/// cite: ame2020
pub const AME2020_B_4HE_MEV: &str = qou_constants::ame2020::B_4HE_MEV.value;

/// Parse an exact decimal literal into a `rug::Float` of precision `prec`.
pub fn parse_dec(prec: u32, s: &str) -> Float {
    Float::parse(s)
        .unwrap_or_else(|e| panic!("invalid decimal literal {s:?}: {e}"))
        .complete(prec)
}

/// Format a `rug::Float` to `dps` significant decimal digits without `f64` conversion.
pub fn fmt_dps(x: &Float, dps: usize) -> String {
    if x.is_zero() {
        return "0".to_string();
    }
    x.to_string_radix(10, Some(dps))
}

/// `Vol(4_1)` and the proton solve now live in [`qou_constants::q0`], the one place `q_0` is
/// computed (issue #11247). Re-exported here so existing callers keep their paths.
pub use qou_constants::q0::{compute_vol_figure_eight, proton_anchor_residual, solve_q0_proton};

/// Complete proton-pinned scalar context at `prec_bits`.
#[derive(Debug, Clone)]
pub struct Q0Params {
    pub prec_bits: u32,
    pub q: Float,
    pub q_inv: Float,
    pub h: Float,
    pub hbar_q: Float,
    pub q2_int: Float,
    pub q3_int: Float,
    pub z_d: Float,
    pub vol_4_1: Float,
    pub m_e_mev: Float,
    pub e0_order_zero_mev: Float,
    pub e0_tower_mev: Float,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Q0SummaryJson {
    pub q0_anchor: String,
    pub prec_bits: u32,
    pub out_dps: usize,
    pub q0: String,
    pub h: String,
    pub hbar_q: String,
    pub z_d: String,
    pub vol_figure_eight: String,
    pub m_e_mev: String,
    pub e0_order_zero_mev: String,
    pub e0_tower_mev: String,
}

impl Q0Params {
    pub fn proton_pinned(prec_bits: u32, q0_override: Option<&str>) -> Self {
        assert!(
            prec_bits >= MIN_PREC_BITS,
            "prec_bits ({prec_bits}) must be >= {MIN_PREC_BITS} (80 dps floor)"
        );
        let vol_4_1 = compute_vol_figure_eight(prec_bits);
        let q = match q0_override {
            Some(s) => parse_dec(prec_bits, s),
            None => solve_q0_proton(prec_bits, None),
        };
        let one = Float::with_val(prec_bits, 1);
        let q_inv = Float::with_val(prec_bits, &one / &q);
        let h = Float::with_val(prec_bits, &q - &q_inv);
        let hbar_q = Float::with_val(prec_bits, &one - &q_inv);
        let q2_int = Float::with_val(prec_bits, &q + &q_inv);
        let q2 = Float::with_val(prec_bits, &q * &q);
        let q_inv2 = Float::with_val(prec_bits, &q_inv * &q_inv);
        let q3_int = q2.clone() + &one + &q_inv2;

        let q3 = Float::with_val(prec_bits, &q2 * &q);
        let q2_plus_1 = Float::with_val(prec_bits, &q2 + &one);
        let z_d = Float::with_val(prec_bits, q3 / q2_plus_1);

        let m_e_mev = parse_dec(prec_bits, CODATA_2022_ME_MEV);
        let q_minus_1 = Float::with_val(prec_bits, &q - &one);
        let denom_0 = Float::with_val(prec_bits, &q * q_minus_1);
        let e0_order_zero_mev = Float::with_val(prec_bits, &m_e_mev / denom_0);
        let one_minus_hbar2 =
            Float::with_val(prec_bits, &one - Float::with_val(prec_bits, &hbar_q * &hbar_q));
        let e0_tower_mev = Float::with_val(prec_bits, &e0_order_zero_mev / one_minus_hbar2);

        Self {
            prec_bits,
            q,
            q_inv,
            h,
            hbar_q,
            q2_int,
            q3_int,
            z_d,
            vol_4_1,
            m_e_mev,
            e0_order_zero_mev,
            e0_tower_mev,
        }
    }

    /// Quantum integer `[m]_q = (q^m - q^-m) / (q - q^-1)`.
    pub fn q_int(&self, m: i32) -> Float {
        let p = self.prec_bits;
        if m == 0 {
            return Float::with_val(p, 0);
        }
        let qm = Float::with_val(p, self.q.clone().pow(m));
        let q_invm = Float::with_val(p, self.q_inv.clone().pow(m));
        Float::with_val(p, (qm - q_invm) / &self.h)
    }

    /// Two-row Convention-D Ocneanu/Schur–Weyl weight `y_{(m-r, r)} = [m - 2r + 1]_q / [2]_q^m`.
    pub fn y_two_row(&self, m: usize, r: usize) -> Float {
        assert!(2 * r <= m, "invalid two-row partition ({}, {})", m - r, r);
        let p = self.prec_bits;
        let num = self.q_int((m - 2 * r + 1) as i32);
        let den = Float::with_val(p, self.q2_int.clone().pow(m as u32));
        Float::with_val(p, num / den)
    }

    pub fn to_summary_json(&self, dps: usize) -> Q0SummaryJson {
        Q0SummaryJson {
            q0_anchor: "proton".to_string(),
            prec_bits: self.prec_bits,
            out_dps: dps,
            q0: fmt_dps(&self.q, dps),
            h: fmt_dps(&self.h, dps),
            hbar_q: fmt_dps(&self.hbar_q, dps),
            z_d: fmt_dps(&self.z_d, dps),
            vol_figure_eight: fmt_dps(&self.vol_4_1, dps),
            m_e_mev: fmt_dps(&self.m_e_mev, dps),
            e0_order_zero_mev: fmt_dps(&self.e0_order_zero_mev, dps),
            e0_tower_mev: fmt_dps(&self.e0_tower_mev, dps),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn vol_4_1_matches_50_digit_reference() {
        let vol = compute_vol_figure_eight(320);
        let ref50 = parse_dec(320, "2.0298832128193072500424051085490405718833786150606");
        let diff = (vol - &ref50).abs();
        let bound = parse_dec(320, "1e-49");
        assert!(diff < bound, "Vol(4_1) mismatch: diff = {diff}");
    }

    #[test]
    fn q0_proton_matches_prefix_and_residual() {
        let p = Q0Params::proton_pinned(320, None);
        let s = fmt_dps(&p.q, 50);
        assert!(
            s.starts_with("1.10997858275138"),
            "unexpected q0^(p) prefix: {s}"
        );
        let mp_me = parse_dec(320, CODATA_2022_MP_OVER_ME);
        let res = proton_anchor_residual(&p.q, &p.vol_4_1, &mp_me, 320).abs();
        assert!(
            res < parse_dec(320, "1e-85"),
            "proton residual too large: {res}"
        );
    }
}
