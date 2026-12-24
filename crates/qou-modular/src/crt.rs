//! Chinese remaindering and rational reconstruction.

use num_bigint::BigInt;
use num_integer::Integer;
use num_rational::BigRational;
use num_traits::{One, Signed, Zero};

/// Combine `x ≡ a (mod m)` with `x ≡ r (mod p)` into `x mod m·p`.
///
/// `m` and `p` must be coprime. Returns `(x, m·p)` with `0 ≤ x < m·p`.
pub fn crt_pair(a: &BigInt, m: &BigInt, r: u32, p: u32) -> (BigInt, BigInt) {
    let pb = BigInt::from(p);
    // Solve a + m·t ≡ r (mod p): t = (r − a)·m^{-1} mod p.
    let m_mod = m.mod_floor(&pb);
    let ext = m_mod.extended_gcd(&pb);
    assert!(ext.gcd.is_one(), "moduli must be coprime");
    let m_inv = ext.x.mod_floor(&pb);
    let t = ((BigInt::from(r) - a) * m_inv).mod_floor(&pb);
    let modulus = m * &pb;
    ((a + m * t).mod_floor(&modulus), modulus)
}

/// Lift `x mod m` to the representative in `(−m/2, m/2]`.
pub fn symmetric_lift(x: &BigInt, m: &BigInt) -> BigInt {
    let x = x.mod_floor(m);
    if &x * 2 > *m {
        x - m
    } else {
        x
    }
}

/// Rational reconstruction (Wang): find `n/d` with `n ≡ d·x (mod m)`,
/// `|n| ≤ N`, `0 < d ≤ D`, where `N = D = ⌊√(m/2)⌋`.
///
/// Returns `None` when no such fraction exists, which means more primes are needed.
pub fn rational_reconstruct(x: &BigInt, m: &BigInt) -> Option<BigRational> {
    let bound = (m / 2u32).sqrt();
    let (mut r0, mut r1) = (m.clone(), x.mod_floor(m));
    let (mut t0, mut t1) = (BigInt::zero(), BigInt::one());
    while r1 > bound {
        let q = &r0 / &r1;
        let r2 = &r0 - &q * &r1;
        let t2 = &t0 - &q * &t1;
        r0 = std::mem::replace(&mut r1, r2);
        t0 = std::mem::replace(&mut t1, t2);
    }
    if t1.is_zero() || t1.abs() > bound {
        return None;
    }
    if !r1.gcd(&t1).is_one() {
        return None;
    }
    Some(BigRational::new(r1, t1))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::prime::{rational_mod_p, PRIMES_31};

    #[test]
    fn reconstructs_a_small_rational_from_two_primes() {
        let target = BigRational::new((-7).into(), 3.into());
        let (mut x, mut m) = (BigInt::zero(), BigInt::one());
        for &p in &PRIMES_31[..2] {
            let r = rational_mod_p(&target, p).unwrap();
            (x, m) = crt_pair(&x, &m, r, p);
        }
        assert_eq!(rational_reconstruct(&x, &m), Some(target));
    }

    #[test]
    fn symmetric_lift_is_centered() {
        let m = BigInt::from(10);
        assert_eq!(symmetric_lift(&BigInt::from(9), &m), BigInt::from(-1));
        assert_eq!(symmetric_lift(&BigInt::from(5), &m), BigInt::from(5));
    }
}
