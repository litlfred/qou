//! Generator actions on a normal-form basis, and word sweeps.

use gs_basis::RingScalar;
use num_rational::BigRational;
use qou_modular::prime::{add_mod, mul_mod, rational_mod_p};

use crate::sparse::SparseVec;

/// Right action of the algebra's generators on its normal-form basis.
///
/// `column(g, j)` is the normal form of `b_j · g_g`, as `(row, coefficient)`
/// pairs. For the Hecke and Temperley–Lieb towers each column has at most two
/// nonzeros; in the coloured tower, at most `k + 1`.
pub trait GeneratorAction<R: RingScalar> {
    /// Dimension of the basis.
    fn dim(&self) -> usize;
    /// Number of generators.
    fn num_generators(&self) -> usize;
    /// Normal form of `b_j · g`.
    fn column(&self, g: usize, j: usize) -> Vec<(usize, R)>;
}

/// `v · g`.
pub fn apply<R: RingScalar, A: GeneratorAction<R>>(a: &A, g: usize, v: &SparseVec<R>) -> SparseVec<R> {
    let mut out = SparseVec::zero();
    for (j, c) in v.iter() {
        for (i, m) in a.column(g, *j) {
            out.add_term(i, c.mul_val(&m));
        }
    }
    out
}

/// `v · g_{w_1} · g_{w_2} ⋯` (the word is read left to right).
pub fn sweep<R: RingScalar, A: GeneratorAction<R>>(a: &A, word: &[usize], v: &SparseVec<R>) -> SparseVec<R> {
    word.iter().fold(v.clone(), |acc, &g| apply(a, g, &acc))
}

/// The same sweep modulo the prime `p`, from an action with rational
/// coefficients, returning a dense `u32` vector of length `dim` (the layout a
/// GPU buffer uses). `None` if `p` divides a denominator met on the way.
///
/// The result is a candidate; lift it with `qou_modular::lift_vector` and check
/// it against [`sweep`] or another exact gate before use.
pub fn sweep_mod_p<A: GeneratorAction<BigRational>>(
    a: &A,
    word: &[usize],
    v: &SparseVec<BigRational>,
    p: u32,
) -> Option<Vec<u32>> {
    let n = a.dim();
    let mut cur = vec![0u32; n];
    for (j, c) in v.iter() {
        cur[*j] = rational_mod_p(c, p)?;
    }
    for &g in word {
        let mut next = vec![0u32; n];
        for (j, &cj) in cur.iter().enumerate() {
            if cj == 0 {
                continue;
            }
            for (i, m) in a.column(g, j) {
                let mp = rational_mod_p(&m, p)?;
                next[i] = add_mod(next[i], mul_mod(cj, mp, p), p);
            }
        }
        cur = next;
    }
    Some(cur)
}
