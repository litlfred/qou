//! The finite commutative ring `Z/NZ`.

use std::fmt;

use gs_basis::scalar::RingScalar;

/// An element of `Z/NZ`, stored as its least non-negative residue. `N` must be at least 2.
///
/// `N` prime gives a finite field; any other `N` gives a finite ring with zero divisors,
/// where [`RingScalar::try_inv`] returns `None` on non-units.
#[derive(Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Debug)]
pub struct ZMod<const N: u64>(u64);

impl<const N: u64> ZMod<N> {
    /// The residue of `n` mod `N`.
    pub fn new(n: i64) -> Self {
        assert!(N >= 2, "ZMod needs N >= 2");
        let m = N as i128;
        Self((((n as i128) % m + m) % m) as u64)
    }

    /// The least non-negative residue.
    pub fn residue(self) -> u64 {
        self.0
    }

    /// The modulus `N`.
    pub const fn modulus() -> u64 {
        N
    }

    /// Every element, in residue order.
    pub fn all() -> impl Iterator<Item = Self> {
        (0..N).map(Self)
    }
}

impl<const N: u64> fmt::Display for ZMod<N> {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{} mod {}", self.0, N)
    }
}

fn mulmod(a: u64, b: u64, n: u64) -> u64 {
    ((a as u128 * b as u128) % n as u128) as u64
}

impl<const N: u64> RingScalar for ZMod<N> {
    fn zero() -> Self {
        Self(0)
    }
    fn one() -> Self {
        Self(1 % N)
    }
    fn from_i64(n: i64) -> Self {
        Self::new(n)
    }
    fn is_zero(&self) -> bool {
        self.0 == 0
    }
    fn neg_val(&self) -> Self {
        Self((N - self.0) % N)
    }
    fn add_val(&self, rhs: &Self) -> Self {
        Self(((self.0 as u128 + rhs.0 as u128) % N as u128) as u64)
    }
    fn mul_val(&self, rhs: &Self) -> Self {
        Self(mulmod(self.0, rhs.0, N))
    }
    /// Inverse by the extended Euclidean algorithm; `None` exactly when `gcd(self, N) != 1`.
    fn try_inv(&self) -> Option<Self> {
        let (mut r0, mut r1) = (N as i128, self.0 as i128);
        let (mut t0, mut t1) = (0i128, 1i128);
        while r1 != 0 {
            let k = r0 / r1;
            (r0, r1) = (r1, r0 - k * r1);
            (t0, t1) = (t1, t0 - k * t1);
        }
        if r0 != 1 {
            return None;
        }
        let m = N as i128;
        Some(Self((((t0 % m) + m) % m) as u64))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn inverses_mod_prime() {
        for a in ZMod::<101>::all().skip(1) {
            assert_eq!(a.mul_val(&a.try_inv().unwrap()), ZMod::one());
        }
    }

    #[test]
    fn zero_divisors_have_no_inverse() {
        assert!(ZMod::<12>::new(4).try_inv().is_none());
        assert_eq!(ZMod::<12>::new(5).try_inv(), Some(ZMod::new(5)));
        assert_eq!(ZMod::<7>::new(-1), ZMod::new(6));
    }
}
