//! Worked example: the rank-two Hecke algebra.

use gs_basis::RingScalar;

use crate::action::GeneratorAction;

/// `H_2(q)` with normal-form basis `b_0 = 1`, `b_1 = σ` and
/// `σ² = h·σ + 1`, `h = q − q^{-1}` (AGENTS §7a; the Lean structure stores
/// `a + b·σ` as the pair `(a, b)`).
///
/// lean-ref: qou:QOU.MathlibExt.HeckeRankTwoMarkov.Hecke2 defines
#[derive(Clone, Debug)]
pub struct HeckeRank2<R> {
    /// The value of `h = q − q^{-1}` in the coefficient ring.
    pub h: R,
}

impl<R: RingScalar> GeneratorAction<R> for HeckeRank2<R> {
    fn dim(&self) -> usize {
        2
    }

    fn num_generators(&self) -> usize {
        1
    }

    /// Right multiplication by `σ`: `1·σ = σ`, `σ·σ = 1 + h·σ`.
    ///
    /// lean-ref: qou:QOU.MathlibExt.HeckeRankTwoMarkov.Hecke2.sigma_sq computes
    fn column(&self, g: usize, j: usize) -> Vec<(usize, R)> {
        assert_eq!(g, 0, "H_2 has one generator");
        match j {
            0 => vec![(1, R::one())],
            1 => vec![(0, R::one()), (1, self.h.clone())],
            _ => panic!("basis index out of range"),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::action::{sweep, sweep_mod_p};
    use crate::sparse::SparseVec;
    use gs_basis::LaurentPoly;
    use num_bigint::BigInt;
    use num_rational::BigRational;
    use qou_modular::{lift_vector, Certainty, PRIMES_31};

    type Lq = LaurentPoly<BigInt>;

    #[test]
    fn sigma_squared_is_one_plus_h_sigma_over_laurent_polys() {
        let a = HeckeRank2 { h: Lq::h() };
        let v = sweep(&a, &[0, 0], &SparseVec::basis(0));
        assert_eq!(v.coeff(0), Lq::constant(BigInt::from(1)));
        assert_eq!(v.coeff(1), Lq::h());
    }

    /// The §10.5 experiment in miniature: at q = 3/2 the exact sweep and the
    /// mod-p sweep lifted by CRT give identical rationals.
    #[test]
    fn mod_p_lift_matches_exact_sweep_at_three_halves() {
        let q = BigRational::new(3.into(), 2.into());
        let h = &q - q.recip(); // 5/6
        let a = HeckeRank2 { h };
        let word = [0usize; 7];
        let exact = sweep(&a, &word, &SparseVec::basis(0));
        let lifted = lift_vector(|p| sweep_mod_p(&a, &word, &SparseVec::basis(0), p), &PRIMES_31);
        assert_eq!(lifted.certainty, Certainty::StableUnderExtraPrime);
        let vals = lifted.values.unwrap();
        assert_eq!(vals, vec![exact.coeff(0), exact.coeff(1)]);
    }
}
