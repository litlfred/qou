//! A closed f64 interval, rounded outward, for on-screen readings only.
//!
//! **CPU side only.** WebGPU has no f64. A number shown on screen comes from
//! here or from the exact layer, never read back from the GPU (design note §3.5).
//!
//! Every operation returns an interval that contains the exact result for all
//! real operands in its inputs. The argument is the same each time: IEEE 754
//! rounds `+`, `−`, `×` and `÷` to a nearest double, so the exact endpoint lies
//! strictly between the neighbours of the computed one, and `next_down` /
//! `next_up` step onto those neighbours. This also covers overflow (an endpoint
//! that rounds to `+∞` is at least `f64::MAX`) and underflow to zero.
//! Transcendental functions are not provided: the standard library does not
//! promise an error bound for them.

use std::ops::{Add, Div, Mul, Neg, Sub};

use num_rational::BigRational;
use num_traits::ToPrimitive;

/// The closed interval `[lo, hi]`; an infinite endpoint means unbounded on that side.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Interval {
    /// Lower bound.
    pub lo: f64,
    /// Upper bound.
    pub hi: f64,
}

impl Interval {
    /// The whole real line.
    pub const REAL: Interval = Interval { lo: f64::NEG_INFINITY, hi: f64::INFINITY };

    /// The degenerate interval `[x, x]` at the double `x` (not at the decimal it
    /// was written as: use [`Interval::enclose`] for that).
    ///
    /// # Panics
    /// If `x` is not finite.
    pub fn point(x: f64) -> Self {
        assert!(x.is_finite(), "a point must be finite");
        Self { lo: x, hi: x }
    }

    /// `[lo, hi]`; panics if `lo > hi` or either is NaN.
    pub fn new(lo: f64, hi: f64) -> Self {
        assert!(lo <= hi, "empty interval");
        Self { lo, hi }
    }

    /// An interval containing the exact rational `r`, at most one double wide on
    /// each side of a double near `r`.
    pub fn enclose(r: &BigRational) -> Self {
        let mut lo = r.to_f64().unwrap_or(0.0);
        let mut hi = lo;
        while !le_rational(lo, r) {
            lo = lo.next_down();
        }
        while !ge_rational(hi, r) {
            hi = hi.next_up();
        }
        Self { lo, hi }
    }

    /// Whether the double `x` lies in the interval.
    pub fn contains(&self, x: f64) -> bool {
        self.lo <= x && x <= self.hi
    }

    /// Whether the exact rational `r` lies in the interval, decided exactly.
    pub fn contains_rational(&self, r: &BigRational) -> bool {
        le_rational(self.lo, r) && ge_rational(self.hi, r)
    }

    /// An upper bound for the width `hi − lo`.
    pub fn width(&self) -> f64 {
        if self.lo == self.hi {
            0.0
        } else {
            (self.hi - self.lo).next_up()
        }
    }

    /// `1/self`, or `None` when the interval contains zero.
    pub fn recip(self) -> Option<Self> {
        if self.contains(0.0) {
            return None;
        }
        Some(Self::widen(1.0 / self.hi, 1.0 / self.lo))
    }

    /// `self / o`, or `None` when `o` contains zero.
    pub fn checked_div(self, o: Interval) -> Option<Self> {
        if o.contains(0.0) {
            return None;
        }
        Some(Self::hull([self.lo / o.lo, self.lo / o.hi, self.hi / o.lo, self.hi / o.hi]))
    }

    fn widen(lo: f64, hi: f64) -> Self {
        Self { lo: lo.next_down(), hi: hi.next_up() }
    }

    /// Outward-rounded hull of the four endpoint products or quotients. `0 · ∞`
    /// and `∞ / ∞` give NaN; for `0 · ∞` the limit over the finite reals in the
    /// interval is 0, and for `∞ / ∞` every value of one sign occurs.
    fn hull(c: [f64; 4]) -> Self {
        if c.iter().any(|x| x.is_nan()) {
            return Self::REAL;
        }
        let lo = c.iter().copied().fold(f64::INFINITY, f64::min);
        let hi = c.iter().copied().fold(f64::NEG_INFINITY, f64::max);
        Self::widen(lo, hi)
    }
}

fn le_rational(x: f64, r: &BigRational) -> bool {
    match BigRational::from_float(x) {
        Some(e) => e <= *r,
        None => x == f64::NEG_INFINITY,
    }
}

fn ge_rational(x: f64, r: &BigRational) -> bool {
    match BigRational::from_float(x) {
        Some(e) => e >= *r,
        None => x == f64::INFINITY,
    }
}

impl Add for Interval {
    type Output = Interval;
    fn add(self, o: Interval) -> Interval {
        Interval::widen(self.lo + o.lo, self.hi + o.hi)
    }
}

impl Sub for Interval {
    type Output = Interval;
    fn sub(self, o: Interval) -> Interval {
        Interval::widen(self.lo - o.hi, self.hi - o.lo)
    }
}

impl Neg for Interval {
    type Output = Interval;
    fn neg(self) -> Interval {
        Interval { lo: -self.hi, hi: -self.lo }
    }
}

impl Mul for Interval {
    type Output = Interval;
    fn mul(self, o: Interval) -> Interval {
        // 0 · ∞ is 0 here: every real in the unbounded side is finite.
        let m = |a: f64, b: f64| if a == 0.0 || b == 0.0 { 0.0 } else { a * b };
        Interval::hull([m(self.lo, o.lo), m(self.lo, o.hi), m(self.hi, o.lo), m(self.hi, o.hi)])
    }
}

impl Div for Interval {
    type Output = Interval;
    /// [`Interval::checked_div`], giving the whole line when `o` contains zero.
    fn div(self, o: Interval) -> Interval {
        self.checked_div(o).unwrap_or(Interval::REAL)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rat(n: i64, d: i64) -> BigRational {
        BigRational::new(n.into(), d.into())
    }

    #[test]
    fn encloses_the_decimal_one_tenth() {
        let r = rat(1, 10);
        let i = Interval::enclose(&r);
        assert!(i.contains_rational(&r) && i.lo < i.hi);
        assert!(!Interval::point(0.1).contains_rational(&r), "0.1 is not 1/10");
        let s = i + i + i;
        assert!(s.contains_rational(&rat(3, 10)) && s.width() < 1e-15);
        assert_eq!(Interval::enclose(&rat(3, 2)), Interval::point(1.5));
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
        for _ in 0..2_000 {
            let mut r = || {
                let n = (next() >> 12) as i64 - (1 << 51);
                let d = (next() >> (next() % 50 + 13)) as i64 + 1;
                rat(n, d)
            };
            let (a, b) = (r(), r());
            let (ia, ib) = (Interval::enclose(&a), Interval::enclose(&b));
            assert!((ia + ib).contains_rational(&(&a + &b)));
            assert!((ia - ib).contains_rational(&(&a - &b)));
            assert!((ia * ib).contains_rational(&(&a * &b)));
            assert!((-ia).contains_rational(&-&a));
            if !ib.contains(0.0) {
                assert!((ia / ib).contains_rational(&(&a / &b)));
                assert!(ib.recip().unwrap().contains_rational(&b.recip()));
            }
        }
    }

    #[test]
    fn overflow_underflow_and_unbounded_sides() {
        let big = Interval::point(f64::MAX);
        assert_eq!(big + big, Interval { lo: f64::MAX, hi: f64::INFINITY });
        let tiny = Interval::point(f64::MIN_POSITIVE);
        let t2 = tiny * tiny;
        assert!(t2.lo <= 0.0 && t2.hi > 0.0, "the exact product is positive");
        let ray = Interval::new(1.0, f64::INFINITY);
        let z = Interval::new(0.0, 1.0) * ray;
        assert!(z.lo <= 0.0 && z.hi == f64::INFINITY);
        assert_eq!(ray / Interval::new(-1.0, 1.0), Interval::REAL);
        assert_eq!(Interval::new(0.0, 2.0).recip(), None);
    }
}
