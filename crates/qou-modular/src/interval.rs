//! A closed interval with fixed-point endpoints, rounded outward, for readings.
//!
//! The endpoints are integers over `2^bits`, so there is no floating point: every
//! operation computes the exact endpoint and rounds it down or up to the grid.
//! The result contains the exact value for all real operands in the inputs, and
//! each endpoint moves by less than one grid step.
//!
//! **CPU side only.** A number shown on screen comes from here or from the exact
//! layer, never read back from the GPU (design note §3.5).

use std::ops::{Add, Mul, Neg, Sub};

use num_bigint::BigInt;
use num_integer::Integer;
use num_rational::BigRational;
use num_traits::{Signed, Zero};

/// The closed interval `[lo / 2^bits, hi / 2^bits]`.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Interval {
    lo: BigInt,
    hi: BigInt,
    bits: u32,
}

/// `⌊n/d⌋` and `⌈n/d⌉`, for `d ≠ 0`.
fn floor_ceil(n: &BigInt, d: &BigInt) -> (BigInt, BigInt) {
    (n.div_floor(d), -((-n).div_floor(d)))
}

impl Interval {
    /// The smallest interval on the grid `2^-bits` that contains `r`.
    pub fn enclose(r: &BigRational, bits: u32) -> Self {
        let (lo, hi) = floor_ceil(&(r.numer() << bits), r.denom());
        Self { lo, hi, bits }
    }

    /// The smallest interval on the grid containing both `a` and `b`.
    pub fn between(a: &BigRational, b: &BigRational, bits: u32) -> Self {
        let (a, b) = (Self::enclose(a, bits), Self::enclose(b, bits));
        Self { lo: a.lo.min(b.lo), hi: a.hi.max(b.hi), bits }
    }

    /// The lower endpoint, exactly.
    pub fn lower(&self) -> BigRational {
        BigRational::new(self.lo.clone(), BigInt::from(1) << self.bits)
    }

    /// The upper endpoint, exactly.
    pub fn upper(&self) -> BigRational {
        BigRational::new(self.hi.clone(), BigInt::from(1) << self.bits)
    }

    /// `hi − lo`, exactly.
    pub fn width(&self) -> BigRational {
        self.upper() - self.lower()
    }

    /// Whether `r` lies in the interval.
    pub fn contains(&self, r: &BigRational) -> bool {
        self.lower() <= *r && *r <= self.upper()
    }

    /// Whether zero lies in the interval.
    pub fn contains_zero(&self) -> bool {
        !self.lo.is_positive() && !self.hi.is_negative()
    }

    /// `self / o`, or `None` when `o` contains zero.
    pub fn checked_div(&self, o: &Interval) -> Option<Self> {
        self.same_grid(o);
        if o.contains_zero() {
            return None;
        }
        let quotients = self.corners(o).map(|(a, b)| floor_ceil(&(a << self.bits), b));
        Some(Self::hull(quotients, self.bits))
    }

    /// `1 / self`, or `None` when the interval contains zero.
    pub fn recip(&self) -> Option<Self> {
        let one = BigInt::from(1) << self.bits;
        Self { lo: one.clone(), hi: one, bits: self.bits }.checked_div(self)
    }

    fn same_grid(&self, o: &Interval) {
        assert_eq!(self.bits, o.bits, "intervals on different grids");
    }

    fn corners<'a>(&'a self, o: &'a Interval) -> [(&'a BigInt, &'a BigInt); 4] {
        [(&self.lo, &o.lo), (&self.lo, &o.hi), (&self.hi, &o.lo), (&self.hi, &o.hi)]
    }

    /// Smallest floor and largest ceiling: a product or quotient is monotone in each
    /// operand, so its extremes are at the corners.
    fn hull(c: [(BigInt, BigInt); 4], bits: u32) -> Self {
        let [mut lo, mut hi] = [c[0].0.clone(), c[0].1.clone()];
        for (l, h) in c {
            lo = lo.min(l);
            hi = hi.max(h);
        }
        Self { lo, hi, bits }
    }
}

impl std::fmt::Display for Interval {
    /// `[lo, hi]` in decimal, still rounded outward, to the digits the grid carries.
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        // 10^digits <= 2^bits, since 10^3 < 2^10.
        let digits = self.bits as usize * 3 / 10;
        let scale = BigInt::from(10).pow(digits as u32);
        let one = BigInt::from(1) << self.bits;
        let show = |x: BigInt| {
            let sign = if x.is_negative() { "-" } else { "" };
            let (whole, frac) = x.abs().div_rem(&scale);
            if digits == 0 {
                format!("{sign}{whole}")
            } else {
                format!("{sign}{whole}.{frac:0>digits$}")
            }
        };
        let lo = floor_ceil(&(&self.lo * &scale), &one).0;
        let hi = floor_ceil(&(&self.hi * &scale), &one).1;
        write!(f, "[{}, {}]", show(lo), show(hi))
    }
}

impl Add for &Interval {
    type Output = Interval;
    fn add(self, o: &Interval) -> Interval {
        self.same_grid(o);
        Interval { lo: &self.lo + &o.lo, hi: &self.hi + &o.hi, bits: self.bits }
    }
}

impl Sub for &Interval {
    type Output = Interval;
    fn sub(self, o: &Interval) -> Interval {
        self.same_grid(o);
        Interval { lo: &self.lo - &o.hi, hi: &self.hi - &o.lo, bits: self.bits }
    }
}

impl Neg for &Interval {
    type Output = Interval;
    fn neg(self) -> Interval {
        Interval { lo: -&self.hi, hi: -&self.lo, bits: self.bits }
    }
}

impl Mul for &Interval {
    type Output = Interval;
    fn mul(self, o: &Interval) -> Interval {
        self.same_grid(o);
        let one = BigInt::from(1) << self.bits;
        let products = self.corners(o).map(|(a, b)| {
            let n = a * b;
            if n.is_zero() {
                (BigInt::zero(), BigInt::zero())
            } else {
                floor_ceil(&n, &one)
            }
        });
        Interval::hull(products, self.bits)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rat(n: i64, d: i64) -> BigRational {
        BigRational::new(n.into(), d.into())
    }

    #[test]
    fn encloses_one_tenth_within_one_step() {
        let r = rat(1, 10);
        let i = Interval::enclose(&r, 53);
        let step = BigRational::new(1.into(), BigInt::from(1) << 53);
        assert!(i.contains(&r) && i.width() == step);
        let s = &(&i + &i) + &i;
        assert!(s.contains(&rat(3, 10)) && s.width() == step * BigInt::from(3));
        assert!(Interval::enclose(&rat(3, 2), 4).width().is_zero(), "3/2 is on the grid");
    }

    /// Exact check of the enclosure property on pseudo-random rationals of very
    /// different sizes, for all four operations.
    #[test]
    fn operations_contain_the_exact_result() {
        let mut x: u64 = 0x9e37_79b9_7f4a_7c15;
        let mut next = || {
            x ^= x << 13;
            x ^= x >> 7;
            x ^= x << 17;
            x
        };
        for k in 0..2_000 {
            let bits = [0, 1, 20, 64][k % 4];
            let mut r = || {
                let n = (next() >> 12) as i64 - (1 << 51);
                let d = (next() >> (next() % 50 + 13)) as i64 + 1;
                rat(n, d)
            };
            let (a, a2, b, b2) = (r(), r(), r(), r());
            let (ia, ib) = (Interval::between(&a, &a2, bits), Interval::between(&b, &b2, bits));
            for (a, b) in [(&a, &b), (&a, &b2), (&a2, &b), (&a2, &b2)] {
                assert!((&ia + &ib).contains(&(a + b)));
                assert!((&ia - &ib).contains(&(a - b)));
                assert!((&ia * &ib).contains(&(a * b)));
                assert!((-&ia).contains(&-a));
                if let Some(q) = ia.checked_div(&ib) {
                    assert!(q.contains(&(a / b)));
                    assert!(ib.recip().unwrap().contains(&b.recip()));
                }
            }
        }
    }

    #[test]
    fn signs_zero_and_display() {
        let i = Interval::between(&rat(-1, 1), &rat(2, 1), 10);
        assert_eq!(i.recip(), None);
        let sq = &i * &i;
        assert_eq!((sq.lower(), sq.upper()), (rat(-2, 1), rat(4, 1)));
        assert_eq!(Interval::enclose(&rat(-1, 3), 10).to_string(), "[-0.334, -0.333]");
        assert_eq!(Interval::enclose(&rat(5, 1), 2).to_string(), "[5, 5]");
    }
}
