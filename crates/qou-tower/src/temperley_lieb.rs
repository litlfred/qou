//! The Temperley–Lieb tower: diagrams numbered by Catalan rank, and the action
//! of a generator on that basis.
//!
//! The algebra, its diagrams and its skein conventions are those of
//! [`gs_basis::temperley_lieb`]; this module adds the numbering, so a coefficient
//! vector is a flat array of length `C_n` and never needs a diagram table.
//!
//! lean-ref: qou:QOU.MathlibExt.TemperleyLieb.TemperleyLiebAlgebra computes
//!
//! defined-in: rem:glossary-temperley-lieb-algebra

use gs_basis::temperley_lieb::{PlanarMatching, TemperleyLiebBasis, TemperleyLiebElement};
use gs_basis::RingScalar;

use crate::action::GeneratorAction;
use crate::sparse::SparseVec;

/// Ranking of the non-crossing diagrams on `n` strands by `0..C_n`.
///
/// Read the `2n` boundary points clockwise (top left to right, then bottom right
/// to left) and write "open" at the first end of each chord and "close" at the
/// second. This is a balanced word; diagrams are ordered lexicographically with
/// "open" before "close", which is the order of
/// [`TemperleyLiebBasis::enumerate_diagrams`].
#[derive(Clone, Debug)]
pub struct CatalanRank {
    n: usize,
    /// `completions[m][h]`: words of length `m` from height `h` down to 0 that
    /// never go below 0.
    completions: Vec<Vec<usize>>,
}

impl CatalanRank {
    /// The ranking for `n` strands.
    ///
    /// # Panics
    /// If `C_n` does not fit a `usize`.
    pub fn new(n: usize) -> Self {
        let mut completions = vec![vec![0usize; 2 * n + 2]; 2 * n + 1];
        completions[0][0] = 1;
        for m in 1..=2 * n {
            // Heights above 2n − m are not reachable, and would overflow first.
            for h in 0..=m.min(2 * n - m) {
                let down = if h > 0 { completions[m - 1][h - 1] } else { 0 };
                completions[m][h] =
                    completions[m - 1][h + 1].checked_add(down).expect("Catalan number too large");
            }
        }
        Self { n, completions }
    }

    /// Number of strands.
    pub fn num_strands(&self) -> usize {
        self.n
    }

    /// The Catalan number `C_n`.
    pub fn count(&self) -> usize {
        self.completions[2 * self.n][0]
    }

    fn boundary(&self) -> impl Iterator<Item = usize> {
        (0..self.n).chain((self.n..2 * self.n).rev())
    }

    /// The rank of `d`.
    ///
    /// # Panics
    /// If `d` has a different number of strands.
    pub fn rank(&self, d: &PlanarMatching) -> usize {
        assert_eq!(d.num_strands(), self.n, "wrong number of strands");
        let mut seen = vec![false; 2 * self.n];
        let (mut rank, mut height) = (0, 0);
        for (i, p) in self.boundary().enumerate() {
            seen[p] = true;
            let left = 2 * self.n - i - 1;
            if seen[d.partner_of(p)] {
                // Closing here skips every word that opens here instead.
                rank += self.completions[left][height + 1];
                height -= 1;
            } else {
                height += 1;
            }
        }
        rank
    }

    /// The diagram of the given rank.
    ///
    /// # Panics
    /// If `rank >= C_n`.
    pub fn unrank(&self, mut rank: usize) -> PlanarMatching {
        assert!(rank < self.count(), "rank out of range");
        let mut partner = vec![0u16; 2 * self.n];
        let mut open: Vec<usize> = Vec::with_capacity(self.n);
        for (i, p) in self.boundary().enumerate() {
            let opening = self.completions[2 * self.n - i - 1][open.len() + 1];
            if rank < opening {
                open.push(p);
            } else {
                rank -= opening;
                let o = open.pop().expect("a closing step has an open chord");
                partner[o] = p as u16;
                partner[p] = o as u16;
            }
        }
        PlanarMatching::from_partners(partner).expect("a balanced word is a non-crossing matching")
    }
}

/// Right multiplication by the generators of a [`TemperleyLiebBasis`], in the
/// ranked diagram basis. Each column has at most two nonzeros.
#[derive(Clone, Debug)]
pub struct TemperleyLiebAction<R> {
    rank: CatalanRank,
    delta: R,
    images: Vec<TemperleyLiebElement<R>>,
}

impl<R: RingScalar> TemperleyLiebAction<R> {
    /// The action for the strands, loop value and skein convention of `basis`.
    pub fn new(basis: &TemperleyLiebBasis<R>) -> Self {
        let n = basis.num_strands();
        Self {
            rank: CatalanRank::new(n),
            delta: basis.delta().clone(),
            images: (0..n.saturating_sub(1)).map(|i| basis.generator_image(i)).collect(),
        }
    }

    /// The numbering of the diagram basis.
    pub fn ranking(&self) -> &CatalanRank {
        &self.rank
    }

    /// The unit of the algebra as a coefficient vector.
    pub fn one(&self) -> SparseVec<R> {
        SparseVec::basis(self.rank.rank(&PlanarMatching::identity(self.rank.num_strands())))
    }

    /// The loop-closure trace `Σ_j c_j δ^{loops(d_j)}`, the functional
    /// [`TemperleyLiebElement::loop_closure_trace`] on ranked vectors.
    pub fn loop_closure_trace(&self, v: &SparseVec<R>) -> R {
        v.iter().fold(R::zero(), |acc, (j, c)| {
            let loops = self.rank.unrank(*j).closure_loops() as u32;
            acc.add_val(&c.mul_val(&self.delta.pow_u32(loops)))
        })
    }

    /// `x` as a ranked coefficient vector.
    pub fn to_vector(&self, x: &TemperleyLiebElement<R>) -> SparseVec<R> {
        let mut v = SparseVec::zero();
        for (d, c) in x.terms() {
            v.add_term(self.rank.rank(d), c.clone());
        }
        v
    }
}

impl<R: RingScalar> GeneratorAction<R> for TemperleyLiebAction<R> {
    fn dim(&self) -> usize {
        self.rank.count()
    }

    fn num_generators(&self) -> usize {
        self.images.len()
    }

    fn column(&self, g: usize, j: usize) -> Vec<(usize, R)> {
        let d = self.rank.unrank(j);
        let mut out = SparseVec::zero();
        for (e, c) in self.images[g].terms() {
            let (de, loops) = d.compose(e);
            out.add_term(self.rank.rank(&de), c.mul_val(&self.delta.pow_u32(loops as u32)));
        }
        out.iter().map(|(i, c)| (*i, c.clone())).collect()
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::action::{sweep, sweep_mod_p};
    use gs_basis::LaurentPoly;
    use num_bigint::BigInt;
    use num_rational::BigRational;
    use qou_modular::{lift_laurent, lift_vector, primes_31, Certainty};

    type Basis<R> = TemperleyLiebBasis<R>;

    #[test]
    fn ranking_is_the_enumeration_order() {
        for n in 0..=7 {
            let r = CatalanRank::new(n);
            let all = Basis::<BigInt>::enumerate_diagrams(n);
            assert_eq!(r.count(), all.len());
            for (k, d) in all.iter().enumerate() {
                assert_eq!(r.rank(d), k);
                assert_eq!(&r.unrank(k), d);
            }
        }
        assert_eq!(CatalanRank::new(16).count(), 35_357_670);
    }

    #[test]
    fn crossing_tables_are_not_diagrams() {
        // Top points 0, 1 and bottom points 2, 3: 0–3 and 1–2 cross; 0–2 and 1–3 do not.
        assert_eq!(PlanarMatching::from_partners(vec![3, 2, 1, 0]), None);
        assert_eq!(PlanarMatching::from_partners(vec![2, 3, 0, 1]), Some(PlanarMatching::identity(2)));
        assert_eq!(PlanarMatching::from_partners(vec![0, 1]), None);
    }

    fn at(q: BigRational) -> Basis<BigRational> {
        Basis::with_hecke_projection(6, q).unwrap()
    }

    const WORD: [usize; 12] = [0, 1, 0, 2, 3, 4, 2, 1, 3, 3, 4, 0];

    #[test]
    fn sweep_agrees_with_diagram_arithmetic() {
        let b = at(BigRational::new(3.into(), 2.into()));
        let a = TemperleyLiebAction::new(&b);
        let x = b.project_word_to_diagrams(&WORD);
        let v = sweep(&a, &WORD, &a.one());
        assert_eq!(v, a.to_vector(&x));
        assert_eq!(a.loop_closure_trace(&v), x.loop_closure_trace(b.delta()));
    }

    #[test]
    fn mod_p_sweep_lifts_to_the_exact_vector() {
        let a = TemperleyLiebAction::new(&at(BigRational::new(3.into(), 2.into())));
        let exact = sweep(&a, &WORD, &a.one());
        let l = lift_vector(|p| sweep_mod_p(&a, &WORD, &a.one(), p), &primes_31(12));
        assert_eq!(l.certainty, Certainty::StableUnderExtraPrime);
        let want: Vec<BigRational> = (0..a.dim()).map(|j| exact.coeff(j)).collect();
        assert_eq!(l.values, Some(want));
    }

    /// The whole Laurent polynomial vector from mod-p samples of `q`, against the
    /// sweep over `Z[q, q^{-1}]`. Each letter is `q − e_i`, and a closed loop
    /// gives `q + q^{-1}`, so a word of length `k` lies in `q^{-k} ..= q^k`.
    #[test]
    fn laurent_lift_matches_the_symbolic_sweep() {
        type Lq = LaurentPoly<BigInt>;
        let word = [0usize, 1, 0, 2, 1];
        let k = word.len() as i32;
        let sym = TemperleyLiebAction::new(&Basis::<Lq>::with_hecke_projection(4, Lq::q()).unwrap());
        let exact = sweep(&sym, &word, &sym.one());
        let l = lift_laurent(
            |p, x| {
                let b = Basis::with_hecke_projection(4, BigRational::from_integer(x.into())).unwrap();
                let a = TemperleyLiebAction::new(&b);
                sweep_mod_p(&a, &word, &a.one(), p)
            },
            -k,
            k,
            &primes_31(3),
        )
        .unwrap();
        let coeffs = l.coeffs.unwrap();
        assert_eq!(coeffs.len(), sym.dim());
        for (j, cs) in coeffs.iter().enumerate() {
            for (i, c) in cs.iter().enumerate() {
                let want = BigRational::from_integer(exact.coeff(j).coeff(i as i32 - k));
                assert_eq!(*c, want, "diagram {j}, exponent {}", i as i32 - k);
            }
        }
    }
}
