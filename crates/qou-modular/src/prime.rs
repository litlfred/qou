//! The prime table and `u32` arithmetic modulo a prime below 2^31.
//!
//! Every operation fits the shape a GPU kernel uses (`u32` storage, no 64-bit
//! types in WGSL); the CPU versions here use `u64` internally and are the
//! reference the WGSL versions in `qou-shaders` are tested against.

use num_bigint::BigInt;
use num_integer::Integer;
use num_rational::BigRational;
use num_traits::ToPrimitive;

/// The eight largest primes below 2^31, in decreasing order.
///
/// Sums of two residues stay below 2^32, so a `u32` addition never overflows.
pub const PRIMES_31: [u32; 8] = [
    2_147_483_647,
    2_147_483_629,
    2_147_483_587,
    2_147_483_579,
    2_147_483_563,
    2_147_483_549,
    2_147_483_543,
    2_147_483_497,
];

/// `(a + b) mod p`, for `a, b < p < 2^31`.
pub fn add_mod(a: u32, b: u32, p: u32) -> u32 {
    let s = a + b;
    if s >= p {
        s - p
    } else {
        s
    }
}

/// `(a - b) mod p`, for `a, b < p`.
pub fn sub_mod(a: u32, b: u32, p: u32) -> u32 {
    if a >= b {
        a - b
    } else {
        a + (p - b)
    }
}

/// `(a * b) mod p`.
pub fn mul_mod(a: u32, b: u32, p: u32) -> u32 {
    ((a as u64 * b as u64) % p as u64) as u32
}

/// `a^e mod p` by square-and-multiply.
pub fn pow_mod(mut a: u32, mut e: u64, p: u32) -> u32 {
    let mut acc = 1 % p;
    while e > 0 {
        if e & 1 == 1 {
            acc = mul_mod(acc, a, p);
        }
        a = mul_mod(a, a, p);
        e >>= 1;
    }
    acc
}

/// `a^{-1} mod p` (Fermat), or `None` when `a ≡ 0`.
pub fn inv_mod(a: u32, p: u32) -> Option<u32> {
    if a.is_multiple_of(p) {
        None
    } else {
        Some(pow_mod(a, p as u64 - 2, p))
    }
}

/// Reduce a big integer modulo `p` into `0..p`.
pub fn bigint_mod_p(n: &BigInt, p: u32) -> u32 {
    let r = n.mod_floor(&BigInt::from(p));
    r.to_u32().expect("residue below p fits u32")
}

/// Image of a rational `a/b` in `Z/p`, or `None` when `p` divides the denominator
/// (a "bad prime" for this value; the driver skips it).
pub fn rational_mod_p(r: &BigRational, p: u32) -> Option<u32> {
    let d = bigint_mod_p(r.denom(), p);
    let n = bigint_mod_p(r.numer(), p);
    inv_mod(d, p).map(|di| mul_mod(n, di, p))
}

/// `true` when a residue vector is all zeros (used to detect a zero answer early).
pub fn is_zero_vec(v: &[u32]) -> bool {
    v.iter().all(|x| *x == 0)
}


#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn table_is_decreasing_and_below_2_31() {
        assert!(PRIMES_31.windows(2).all(|w| w[0] > w[1]));
        assert!(PRIMES_31.iter().all(|p| (*p as u64) < (1u64 << 31)));
    }

    #[test]
    fn inverse_round_trips() {
        let p = PRIMES_31[1];
        for a in [1u32, 2, 3, 12345, p - 1] {
            assert_eq!(mul_mod(a, inv_mod(a, p).unwrap(), p), 1);
        }
        assert_eq!(inv_mod(0, p), None);
    }

    #[test]
    fn three_halves_mod_p() {
        let p = PRIMES_31[0];
        let r = BigRational::new(3.into(), 2.into());
        let x = rational_mod_p(&r, p).unwrap();
        assert_eq!(mul_mod(x, 2, p), 3);
    }
}
