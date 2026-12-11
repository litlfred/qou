//! Sparse coefficient vectors over a basis indexed by `usize`.

use std::collections::BTreeMap;

use gs_basis::RingScalar;

/// `Σ_j c_j · b_j` with only nonzero `c_j` stored.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SparseVec<R> {
    entries: BTreeMap<usize, R>,
}

impl<R: RingScalar> SparseVec<R> {
    /// The zero vector.
    pub fn zero() -> Self {
        Self { entries: BTreeMap::new() }
    }

    /// The basis vector `b_j`.
    pub fn basis(j: usize) -> Self {
        let mut v = Self::zero();
        v.add_term(j, R::one());
        v
    }

    /// `self += c · b_j`, pruning zeros.
    pub fn add_term(&mut self, j: usize, c: R) {
        if c.is_zero() {
            return;
        }
        match self.entries.get_mut(&j) {
            Some(e) => {
                let s = e.add_val(&c);
                if s.is_zero() {
                    self.entries.remove(&j);
                } else {
                    *e = s;
                }
            }
            None => {
                self.entries.insert(j, c);
            }
        }
    }

    /// Coefficient of `b_j` (zero if absent).
    pub fn coeff(&self, j: usize) -> R {
        self.entries.get(&j).cloned().unwrap_or_else(R::zero)
    }

    /// Nonzero entries in increasing index order.
    pub fn iter(&self) -> impl Iterator<Item = (&usize, &R)> {
        self.entries.iter()
    }

    /// Number of nonzero entries.
    pub fn nnz(&self) -> usize {
        self.entries.len()
    }
}
