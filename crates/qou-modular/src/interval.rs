//! A closed f64 interval, rounded outward, for on-screen readings only.
//!
//! **CPU side only.** WebGPU has no f64. A number shown on screen comes from
//! here or from the exact layer, never read back from the GPU (design note §3.5).
//!
//! Sketch: `+` and `×` round outward by one ulp on each side, which is
//! conservative for correctly rounded IEEE operations. Transcendental
//! functions are not provided yet.

use std::ops::{Add, Mul};

/// The closed interval `[lo, hi]`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Interval {
    /// Lower bound.
    pub lo: f64,
    /// Upper bound.
    pub hi: f64,
}

impl Interval {
    /// The degenerate interval `[x, x]`.
    pub fn point(x: f64) -> Self {
        Self { lo: x, hi: x }
    }

    /// `[lo, hi]`; panics if `lo > hi`.
    pub fn new(lo: f64, hi: f64) -> Self {
        assert!(lo <= hi, "empty interval");
        Self { lo, hi }
    }

    /// Whether `x` lies in the interval.
    pub fn contains(&self, x: f64) -> bool {
        self.lo <= x && x <= self.hi
    }

    /// Width `hi − lo`.
    pub fn width(&self) -> f64 {
        self.hi - self.lo
    }

    fn widen(lo: f64, hi: f64) -> Self {
        Self { lo: lo.next_down(), hi: hi.next_up() }
    }
}

impl Add for Interval {
    type Output = Interval;
    fn add(self, o: Interval) -> Interval {
        Interval::widen(self.lo + o.lo, self.hi + o.hi)
    }
}

impl Mul for Interval {
    type Output = Interval;
    fn mul(self, o: Interval) -> Interval {
        let c = [self.lo * o.lo, self.lo * o.hi, self.hi * o.lo, self.hi * o.hi];
        let lo = c.iter().cloned().fold(f64::INFINITY, f64::min);
        let hi = c.iter().cloned().fold(f64::NEG_INFINITY, f64::max);
        Interval::widen(lo, hi)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tenth_sum_encloses_three_tenths() {
        let t = Interval::point(0.1);
        let s = t + t + t;
        // 0.1 + 0.1 + 0.1 != 0.3 in f64, but the enclosure contains the f64 0.3.
        assert!(s.contains(0.3));
        assert!(s.width() < 1e-15);
    }
}
