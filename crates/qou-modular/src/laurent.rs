//! Laurent polynomials in `q` from a kernel that only evaluates modulo a prime.
//!
//! The kernel is a function `(p, q mod p) ↦ residues`. For each prime the driver
//! samples it at `hi − lo + 1` points, interpolates `q^{-lo} f(q)` modulo `p`,
//! checks the result at one further point, and then Chinese-remainders the
//! coefficients exactly as [`crate::driver::lift_vector`] does.

use num_rational::BigRational;

use crate::driver::{lift_vector, Certainty};
use crate::prime::{add_mod, inv_mod, mul_mod, pow_mod, sub_mod};

/// Why a Laurent lift stopped.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum LaurentError {
    /// `lo > hi`.
    EmptyDegreeRange,
    /// At this prime, the check point disagreed with the interpolant: some entry
    /// has a term outside `q^lo ..= q^hi`.
    DegreeOutOfRange(u32),
    /// Two samples at this prime had different lengths.
    InconsistentLength(u32),
}

/// A vector of Laurent polynomials with exact rational coefficients.
#[derive(Clone, Debug, PartialEq)]
pub struct LiftedLaurent {
    /// The lowest exponent.
    pub lo: i32,
    /// `coeffs[i][k]` is the coefficient of `q^(lo + k)` in entry `i`, when
    /// reconstruction succeeded.
    pub coeffs: Option<Vec<Vec<BigRational>>>,
    /// The primes used.
    pub primes_used: Vec<u32>,
    /// Bad primes skipped.
    pub primes_skipped: Vec<u32>,
    /// See [`Certainty`]. The exact gate at a rational `q` is still the caller's job.
    pub certainty: Certainty,
}

/// Coefficients `c_0, …, c_{n-1}` modulo `p` of the polynomial of degree `< n`
/// through the `n` points `(xs[i], ys[i])`. The `xs` must be distinct modulo `p`.
///
/// Newton's divided differences, then expansion to the monomial basis.
pub fn interpolate_mod_p(xs: &[u32], ys: &[u32], p: u32) -> Vec<u32> {
    assert_eq!(xs.len(), ys.len(), "one value per point");
    let n = xs.len();
    let mut dd = ys.to_vec();
    for level in 1..n {
        for i in (level..n).rev() {
            let num = sub_mod(dd[i], dd[i - 1], p);
            let den = sub_mod(xs[i], xs[i - level], p);
            dd[i] = mul_mod(num, inv_mod(den, p).expect("sample points must be distinct"), p);
        }
    }
    // Horner on the Newton form: poly ← poly · (x − xs[i]) + dd[i].
    let mut poly = vec![0u32; n];
    for i in (0..n).rev() {
        for k in (0..n).rev() {
            let shifted = if k > 0 { poly[k - 1] } else { 0 };
            poly[k] = sub_mod(shifted, mul_mod(poly[k], xs[i], p), p);
        }
        poly[0] = add_mod(poly[0], dd[i], p);
    }
    poly
}

fn eval_mod_p(c: &[u32], x: u32, p: u32) -> u32 {
    c.iter().rev().fold(0, |acc, &ck| add_mod(mul_mod(acc, x, p), ck, p))
}

/// Lift a vector of Laurent polynomials supported in `q^lo ..= q^hi`.
///
/// `kernel(p, q)` returns the vector at `q` modulo `p`, or `None` when that
/// sample is undefined (for example `q − q^{-1}` is inverted and vanishes); the
/// driver then tries another point, and skips the prime when none is left.
/// Sample points are `2, 3, 4, …`.
pub fn lift_laurent<F>(mut kernel: F, lo: i32, hi: i32, primes: &[u32]) -> Result<LiftedLaurent, LaurentError>
where
    F: FnMut(u32, u32) -> Option<Vec<u32>>,
{
    if lo > hi {
        return Err(LaurentError::EmptyDegreeRange);
    }
    let n = (hi - lo) as usize + 1;
    let mut failure = None;
    let lifted = lift_vector(
        |p| {
            if failure.is_some() {
                return None;
            }
            let mut xs = Vec::with_capacity(n + 1);
            let mut samples: Vec<Vec<u32>> = Vec::with_capacity(n + 1);
            // Allow as many undefined points as there are needed ones, plus a few.
            for x in (2..p).take(2 * n + 16) {
                if xs.len() == n + 1 {
                    break;
                }
                let Some(mut v) = kernel(p, x) else { continue };
                let e = u64::from(lo.unsigned_abs());
                let mut scale = pow_mod(x, e, p);
                if lo > 0 {
                    scale = inv_mod(scale, p)?;
                }
                for r in &mut v {
                    *r = mul_mod(*r, scale, p);
                }
                xs.push(x);
                samples.push(v);
            }
            if xs.len() < n + 1 {
                return None;
            }
            let width = samples[0].len();
            if samples.iter().any(|s| s.len() != width) {
                failure = Some(LaurentError::InconsistentLength(p));
                return None;
            }
            let mut flat = Vec::with_capacity(width * n);
            for j in 0..width {
                let ys: Vec<u32> = samples[..n].iter().map(|s| s[j]).collect();
                let c = interpolate_mod_p(&xs[..n], &ys, p);
                if eval_mod_p(&c, xs[n], p) != samples[n][j] {
                    failure = Some(LaurentError::DegreeOutOfRange(p));
                    return None;
                }
                flat.extend(c);
            }
            Some(flat)
        },
        primes,
    );
    if let Some(e) = failure {
        return Err(e);
    }
    Ok(LiftedLaurent {
        lo,
        coeffs: lifted.values.map(|v| v.chunks(n).map(<[BigRational]>::to_vec).collect()),
        primes_used: lifted.primes_used,
        primes_skipped: lifted.primes_skipped,
        certainty: lifted.certainty,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::prime::rational_mod_p;
    use crate::prime_gen::primes_31;

    fn rat(n: i64, d: i64) -> BigRational {
        BigRational::new(n.into(), d.into())
    }

    /// Evaluate `Σ c_k q^{lo+k}` modulo `p`.
    fn eval(cs: &[BigRational], lo: i32, x: u32, p: u32) -> Option<u32> {
        let mut acc = 0;
        for (k, c) in cs.iter().enumerate() {
            let e = lo + k as i32;
            let m = pow_mod(x, u64::from(e.unsigned_abs()), p);
            let m = if e < 0 { inv_mod(m, p)? } else { m };
            acc = add_mod(acc, mul_mod(rational_mod_p(c, p)?, m, p), p);
        }
        Some(acc)
    }

    #[test]
    fn recovers_laurent_coefficients() {
        // q^-2 − 7/3 q + 10^20 q^2 and 5: the big coefficient needs several primes.
        let big = BigRational::from_integer(num_bigint::BigInt::from(10).pow(20));
        let f = vec![rat(1, 1), rat(0, 1), rat(0, 1), rat(-7, 3), big];
        let g = vec![rat(0, 1), rat(0, 1), rat(5, 1), rat(0, 1), rat(0, 1)];
        let out = lift_laurent(
            |p, x| Some(vec![eval(&f, -2, x, p)?, eval(&g, -2, x, p)?]),
            -2,
            2,
            &primes_31(10),
        )
        .unwrap();
        assert_eq!(out.certainty, Certainty::StableUnderExtraPrime);
        assert_eq!(out.coeffs, Some(vec![f, g]));
    }

    #[test]
    fn positive_lowest_exponent_and_undefined_points() {
        let f = vec![rat(3, 1), rat(1, 2)];
        // The kernel refuses q = 2 and q = 3; the driver moves on.
        let out = lift_laurent(
            |p, x| if x < 4 { None } else { Some(vec![eval(&f, 1, x, p)?]) },
            1,
            2,
            &primes_31(4),
        )
        .unwrap();
        assert_eq!(out.coeffs, Some(vec![f]));
    }

    #[test]
    fn too_small_a_degree_range_is_an_error() {
        let f = vec![rat(1, 1), rat(0, 1), rat(1, 1)];
        let primes = primes_31(2);
        let out = lift_laurent(|p, x| Some(vec![eval(&f, 0, x, p)?]), 0, 1, &primes);
        assert_eq!(out, Err(LaurentError::DegreeOutOfRange(primes[0])));
    }
}
