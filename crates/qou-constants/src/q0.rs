//! The substrate pin `q_0`, SOLVED from the KG's CODATA values rather than typed.
//!
//! `q_0` is derived from CAL-1/CAL-2, so no crate should carry it as a literal
//! (issue #11247; `scripts/rust-constant-provenance-check.py` reports any that do).
//! This module is the one place it is computed, at any MPFR precision, from
//! [`crate::codata`] (the KG default edition, `library/reference-dataset-defaults.json`).
//!
//! * [`proton`] — the experimental/production pin (owner directive 2026-08-07): the root of
//!   `m_p/m_e = 2 (Vol(4_1)/hbar_q^2) F_Bor(q) - 12`, `hbar_q = 1 - q^-1`,
//!   `F_Bor = |tr_M(beta_Bor)| [3]_q! / q^3`.
//! * [`muon`] — the ideal CAL-2 pin: `m_mu/m_e = Vol(4_1)/hbar_q^2`, closed form
//!   `q = 1 / (1 - sqrt(Vol(4_1) / (m_mu/m_e)))`.
//! * [`decimal`] — a solved value as an `n`-significant-digit decimal string, for code that
//!   records `q_0` in a witness or feeds it to a rationaliser.
//!
//! At CODATA 2022, `decimal(&proton(320), 50)` is
//! `1.1099785827513808075916690956107688798744991218736`, byte-identical to the literal the
//! hecke-engine bins used to carry, so switching them to this module moves no number.
//!
//! Needs the `mpfr` feature (`rug`, system GMP + MPFR). No `f64` anywhere.

use rug::ops::{CompleteRound, Pow};
use rug::{Assign, Float, Integer, Rational};

/// Parse an exact decimal literal into a `rug::Float` of precision `prec`.
pub fn parse_dec(prec: u32, s: &str) -> Float {
    Float::parse(s)
        .unwrap_or_else(|e| panic!("invalid decimal literal {s:?}: {e}"))
        .complete(prec)
}

/// Compute `Vol(4_1) = 2 * Cl_2(pi / 3)` at `prec` bits using exact rational Bernoulli numbers:
/// `Cl_2(theta) = theta * (1 - ln(theta)) + sum_{k=1}^K |B_{2k}| * theta^(2k+1) / (2k * (2k+1)!)`.
/// At `theta = pi/3`, `(theta / (2*pi))^(2k) = (1/6)^(2k)`, so `K = 80` gives `< 10^-124` truncation error.
pub fn compute_vol_figure_eight(prec: u32) -> Float {
    let work = prec + 64;
    let max_m: usize = 160; // up to B_160 (K = 80)

    // Pascal triangle for binomial coefficients C(n, k) up to max_m + 1.
    let mut binom: Vec<Vec<Integer>> = vec![vec![Integer::from(0); max_m + 2]; max_m + 2];
    for n in 0..=max_m + 1 {
        binom[n][0].assign(1);
        binom[n][n].assign(1);
        for k in 1..n {
            let s = Integer::from(&binom[n - 1][k - 1] + &binom[n - 1][k]);
            binom[n][k] = s;
        }
    }

    // Exact Bernoulli numbers B_0 .. B_{max_m}: sum_{j=0}^m C(m+1, j) B_j = 0 for m >= 1.
    let mut bern: Vec<Rational> = vec![Rational::from(0); max_m + 1];
    bern[0] = Rational::from(1);
    bern[1] = Rational::from((-1, 2));
    for m in (2..=max_m).step_by(2) {
        let mut sum = Rational::from(0);
        // j = 0
        sum += &bern[0];
        // j = 1
        let c1 = Rational::from(&binom[m + 1][1]);
        sum += c1 * &bern[1];
        // even j = 2 .. m-2
        for j in (2..m).step_by(2) {
            let cj = Rational::from(&binom[m + 1][j]);
            sum += cj * &bern[j];
        }
        let denom = Rational::from(&binom[m + 1][m]);
        bern[m] = -sum / denom;
    }

    let pi = Float::with_val(work, rug::float::Constant::Pi);
    let theta = Float::with_val(work, &pi / 3u32);
    let ln_theta = Float::with_val(work, theta.clone().ln());
    let mut cl2 = Float::with_val(work, &theta * (Float::with_val(work, 1) - ln_theta));

    let theta_sq = Float::with_val(work, &theta * &theta);
    let mut theta_pow = theta.clone(); // theta^(2k+1), starts at theta^1 before loop step
    let mut fact = Integer::from(1); // (2k+1)!

    for k in 1..=(max_m / 2) {
        let two_k = 2 * k;
        theta_pow *= &theta_sq; // theta^(2k+1)
        fact *= two_k as u32;
        fact *= (two_k + 1) as u32;

        let b_abs = bern[two_k].clone().abs();
        let coeff_rat = b_abs / Rational::from(&fact * Integer::from(two_k as u32));
        let coeff = Float::with_val(work, coeff_rat);
        let term = Float::with_val(work, coeff * &theta_pow);
        cl2 += &term;
    }

    let vol_work = Float::with_val(work, cl2 * 2u32);
    Float::with_val(prec, vol_work)
}

/// Evaluate the proton anchor residual `R(q) = 2 * (Vol(4_1) / hbar_q^2) * F_Bor(q) - 12 - mp_me`.
pub fn proton_anchor_residual(q: &Float, vol: &Float, mp_me: &Float, work: u32) -> Float {
    let one = Float::with_val(work, 1);
    let q_inv = Float::with_val(work, &one / q);
    let hbar = Float::with_val(work, &one - &q_inv);
    let hbar2 = Float::with_val(work, &hbar * &hbar);

    let h = Float::with_val(work, q - &q_inv);
    let h2 = Float::with_val(work, &h * &h);
    let h4 = Float::with_val(work, &h2 * &h2);
    let h6 = Float::with_val(work, &h4 * &h2);

    // |tr_M(beta_Bor, q)| = (4 + h^2 - 3*h^4 - h^6) / (h^2 + 4)
    let num_bor = Float::with_val(
        work,
        Float::with_val(work, 4) + &h2 - Float::with_val(work, 3u32 * &h4) - &h6,
    );
    let den_bor = Float::with_val(work, &h2 + 4u32);
    let tr_bor = Float::with_val(work, num_bor / den_bor);

    // [3]_q! = [2]_q * [3]_q = (q + q^-1) * (q^2 + 1 + q^-2)
    let q2 = Float::with_val(work, q * q);
    let q_inv2 = Float::with_val(work, &q_inv * &q_inv);
    let q2_int = Float::with_val(work, q + &q_inv);
    let q3_int = q2.clone() + &one + &q_inv2;
    let q3_fact = Float::with_val(work, q2_int * q3_int);
    let q3_pow = Float::with_val(work, &q2 * q);

    let f_bor = Float::with_val(work, (tr_bor * q3_fact) / q3_pow);
    let lhs = Float::with_val(
        work,
        Float::with_val(work, 2u32 * vol) / hbar2 * f_bor - 12u32,
    );
    Float::with_val(work, lhs - mp_me)
}

/// Solve the proton substrate identity for `q_0^(p)` at `prec` bits via secant refinement.
pub fn solve_q0_proton(prec: u32, mp_me_override: Option<&str>) -> Float {
    let work = prec + 64;
    let vol = compute_vol_figure_eight(work);
    let mp_me = parse_dec(work, mp_me_override.unwrap_or(crate::codata::MP_OVER_ME.value));

    let mut q_prev = parse_dec(work, "1.10997858"); // provenance-ok: secant seed, not a pin
    let mut q_curr = parse_dec(work, "1.10997859"); // provenance-ok: secant seed, not a pin
    let mut f_prev = proton_anchor_residual(&q_prev, &vol, &mp_me, work);

    let tol = Float::with_val(work, 10).pow(-((prec as i32 * 3) / 10 + 10));
    for _ in 0..80 {
        let f_curr = proton_anchor_residual(&q_curr, &vol, &mp_me, work);
        if f_curr.clone().abs() < tol {
            break;
        }
        let dq = Float::with_val(work, &q_curr - &q_prev);
        let df = Float::with_val(work, &f_curr - &f_prev);
        if df.is_zero() {
            break;
        }
        let step = Float::with_val(work, (&f_curr * dq) / df);
        q_prev = q_curr.clone();
        f_prev = f_curr;
        q_curr -= step;
    }

    Float::with_val(prec, q_curr)
}

/// The proton pin at `prec` bits, from the default-edition `m_p/m_e`.
pub fn proton(prec: u32) -> Float {
    solve_q0_proton(prec, None)
}

/// The muon (ideal CAL-2) pin at `prec` bits, from the default-edition `m_mu/m_e`.
pub fn muon(prec: u32) -> Float {
    muon_with(prec, crate::codata::MMU_OVER_ME.value)
}

/// The muon pin for an explicit `m_mu/m_e` decimal (e.g. a CODATA-2018 comparison).
pub fn muon_with(prec: u32, mmu_me: &str) -> Float {
    let work = prec + 64;
    let vol = compute_vol_figure_eight(work);
    let r = parse_dec(work, mmu_me);
    let s = Float::with_val(work, &vol / &r).sqrt();
    let q = Float::with_val(work, 1) / (Float::with_val(work, 1) - s);
    Float::with_val(prec, q)
}

/// `x` as a plain decimal string with `sig` significant digits (round to nearest).
///
/// Plain rather than scientific, so it matches the strings already recorded in witnesses
/// (`"1.1099785827513808075916690956107688798744991218736"`). Positive `x` in `[1, 10)` only:
/// that is every `q_0` this module returns; anything else panics rather than misformat.
pub fn decimal(x: &Float, sig: usize) -> String {
    assert!(sig >= 1);
    let s = x.to_string_radix(10, Some(sig));
    // rug gives e.g. "1.1099785827513808075916690956107688798744991218736" or "1.10...e0".
    let (mant, exp) = match s.split_once('e') {
        Some((m, e)) => (m.to_string(), e.parse::<i32>().expect("rug exponent")),
        None => (s.clone(), 0),
    };
    assert_eq!(exp, 0, "decimal() expects a value in [1, 10), got {s}");
    assert!(!mant.starts_with('-'), "decimal() expects a positive value, got {s}");
    mant
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[cfg(not(feature = "codata-2018"))]
    fn proton_pin_matches_the_recorded_50_digit_string() {
        assert_eq!(
            decimal(&proton(320), 50),
            "1.1099785827513808075916690956107688798744991218736"
        );
    }

    #[test]
    #[cfg(not(feature = "codata-2018"))]
    fn muon_pin_matches_q_pinning_witness() {
        // computations/q-pinning-50-digit.witness.json, derived_50_digit.q (CODATA 2022).
        let want = "1.1099785956427390466817951293800017527000655610290";
        assert_eq!(decimal(&muon(320), 50), want);
    }

    #[test]
    fn muon_2018_is_the_codata_2018_derivation() {
        let q = muon_with(320, crate::codata2018::MMU_OVER_ME.value);
        // gp_cross_validate typed this as "...227995870". The true value is
        // ...2279958686225..., so 51 digits round to ...869: the literal was one
        // unit off in its last digit (checked against mpmath at 90 dps).
        assert_eq!(decimal(&q, 51), "1.10997859555418057528159407960950937799328227995869");
    }
}
