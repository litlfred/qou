//! Exact fields the kernels run over: ℚ, and 𝔽_p for a 31-bit prime.
//!
//! A kernel is written once over [`ExactField`]. The run over [`Rationals`] is
//! the checker; the runs over [`PrimeField`] produce residues for
//! `qou_modular::lift_vector`.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::{One, Zero};
use qou_modular::prime::{add_mod, inv_mod, mul_mod, rational_mod_p, sub_mod};

/// Exact field arithmetic, with the field passed as a value.
pub trait ExactField {
    /// Field elements.
    type Elem: Clone + PartialEq + std::fmt::Debug;
    /// `0`.
    fn zero(&self) -> Self::Elem;
    /// `1`.
    fn one(&self) -> Self::Elem;
    /// `a + b`.
    fn add(&self, a: &Self::Elem, b: &Self::Elem) -> Self::Elem;
    /// `a − b`.
    fn sub(&self, a: &Self::Elem, b: &Self::Elem) -> Self::Elem;
    /// `a · b`.
    fn mul(&self, a: &Self::Elem, b: &Self::Elem) -> Self::Elem;
    /// `a⁻¹`, or `None` for `a = 0`.
    fn inv(&self, a: &Self::Elem) -> Option<Self::Elem>;
    /// The image of a rational, or `None` if its denominator vanishes here.
    fn from_rational(&self, r: &BigRational) -> Option<Self::Elem>;

    /// `a = 0`.
    fn is_zero(&self, a: &Self::Elem) -> bool {
        *a == self.zero()
    }
    /// `−a`.
    fn neg(&self, a: &Self::Elem) -> Self::Elem {
        self.sub(&self.zero(), a)
    }
    /// `a^e`.
    fn pow(&self, a: &Self::Elem, e: usize) -> Self::Elem {
        (0..e).fold(self.one(), |acc, _| self.mul(&acc, a))
    }
}

/// ℚ.
#[derive(Clone, Copy, Debug, Default)]
pub struct Rationals;

impl ExactField for Rationals {
    type Elem = BigRational;
    fn zero(&self) -> BigRational {
        BigRational::zero()
    }
    fn one(&self) -> BigRational {
        BigRational::one()
    }
    fn add(&self, a: &BigRational, b: &BigRational) -> BigRational {
        a + b
    }
    fn sub(&self, a: &BigRational, b: &BigRational) -> BigRational {
        a - b
    }
    fn mul(&self, a: &BigRational, b: &BigRational) -> BigRational {
        a * b
    }
    fn inv(&self, a: &BigRational) -> Option<BigRational> {
        (!a.is_zero()).then(|| a.recip())
    }
    fn from_rational(&self, r: &BigRational) -> Option<BigRational> {
        Some(r.clone())
    }
}

/// 𝔽_p; the prime is trusted to be a prime below 2³¹, as in `qou_modular::prime`.
#[derive(Clone, Copy, Debug)]
pub struct PrimeField(pub u32);

impl ExactField for PrimeField {
    type Elem = u32;
    fn zero(&self) -> u32 {
        0
    }
    fn one(&self) -> u32 {
        1
    }
    fn add(&self, a: &u32, b: &u32) -> u32 {
        add_mod(*a, *b, self.0)
    }
    fn sub(&self, a: &u32, b: &u32) -> u32 {
        sub_mod(*a, *b, self.0)
    }
    fn mul(&self, a: &u32, b: &u32) -> u32 {
        mul_mod(*a, *b, self.0)
    }
    fn inv(&self, a: &u32) -> Option<u32> {
        inv_mod(*a, self.0)
    }
    fn from_rational(&self, r: &BigRational) -> Option<u32> {
        rational_mod_p(r, self.0)
    }
}

/// `n` as a rational.
pub fn rational(n: i64, d: i64) -> BigRational {
    BigRational::new(BigInt::from(n), BigInt::from(d))
}
