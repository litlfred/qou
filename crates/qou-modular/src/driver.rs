//! The multi-modular driver: run a mod-p kernel prime by prime, Chinese-remainder
//! the residues, and stop when the rational reconstruction is unchanged after one
//! more prime.
//!
//! The kernel is any function `p ↦ Option<Vec<u32>>` (a CPU sweep, or a GPU
//! dispatch whose output buffer was read back). `None` marks a bad prime for
//! this input (a denominator divisible by `p`); the driver skips it.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::Zero;

use crate::crt::{crt_pair, rational_reconstruct};

/// How far a lifted result has been checked.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Certainty {
    /// Reconstruction succeeded but was not yet confirmed by an extra prime.
    Candidate,
    /// The reconstruction did not change when one more prime was added.
    /// Still not a proof: the caller must also pass the exact gate (e.g. the
    /// exact engine at `q = 3/2`) before quoting the value.
    StableUnderExtraPrime,
}

/// A lifted vector of rationals with the primes used and how far it is checked.
#[derive(Clone, Debug, PartialEq)]
pub struct Lifted {
    /// One rational per entry of the kernel's output, when reconstruction succeeded.
    pub values: Option<Vec<BigRational>>,
    /// The primes whose residues went into the lift.
    pub primes_used: Vec<u32>,
    /// Bad primes skipped.
    pub primes_skipped: Vec<u32>,
    /// See [`Certainty`].
    pub certainty: Certainty,
}

/// Lift a mod-p vector kernel to rationals using primes from `primes`, in order.
pub fn lift_vector<F>(mut kernel: F, primes: &[u32]) -> Lifted
where
    F: FnMut(u32) -> Option<Vec<u32>>,
{
    let mut acc: Option<(Vec<BigInt>, BigInt)> = None;
    let mut last: Option<Vec<BigRational>> = None;
    let mut used = Vec::new();
    let mut skipped = Vec::new();
    for &p in primes {
        let Some(res) = kernel(p) else {
            skipped.push(p);
            continue;
        };
        used.push(p);
        let (xs, m) = match acc.take() {
            None => (res.iter().map(|r| BigInt::from(*r)).collect(), BigInt::from(p)),
            Some((xs, m)) => {
                let mut out = Vec::with_capacity(xs.len());
                let mut modulus = BigInt::zero();
                for (x, r) in xs.iter().zip(res.iter()) {
                    let (y, mm) = crt_pair(x, &m, *r, p);
                    out.push(y);
                    modulus = mm;
                }
                if xs.is_empty() {
                    modulus = &m * BigInt::from(p);
                }
                (out, modulus)
            }
        };
        let rec: Option<Vec<BigRational>> =
            xs.iter().map(|x| rational_reconstruct(x, &m)).collect();
        if rec.is_some() && rec == last {
            return Lifted {
                values: rec,
                primes_used: used,
                primes_skipped: skipped,
                certainty: Certainty::StableUnderExtraPrime,
            };
        }
        last = rec;
        acc = Some((xs, m));
    }
    Lifted {
        values: last,
        primes_used: used,
        primes_skipped: skipped,
        certainty: Certainty::Candidate,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::prime::{rational_mod_p, PRIMES_31};

    #[test]
    fn constant_kernel_becomes_stable() {
        let want = vec![
            BigRational::new(5.into(), 4.into()),
            BigRational::new((-1).into(), 6.into()),
        ];
        let w = want.clone();
        let out = lift_vector(
            |p| w.iter().map(|r| rational_mod_p(r, p)).collect(),
            &PRIMES_31,
        );
        assert_eq!(out.certainty, Certainty::StableUnderExtraPrime);
        assert_eq!(out.values, Some(want));
    }
}
