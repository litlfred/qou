//! Weighted trace of a product of sparse block matrices at MPFR precision
//! (bean `qou-sv7h`).
//!
//! Rust kernel for `computations/mtower_fusion_engine.py::qtrace`, the
//! coloured trace of the colour-fidelity mass tower. The Python side builds,
//! for each block `J` of the fusion basis, the sparse matrices of
//! ρ(σ_g) and ρ(σ_g⁻¹) (from q-6j symbols, with `arb` balls) and passes them
//! here as decimal strings. This module evaluates
//!
//! ```text
//!   Σ_J w_J · tr( Π_i (c⁺_i ρ_J(σ_{g_i}) + c⁻_i ρ_J(σ_{g_i}⁻¹)) )
//! ```
//!
//! with the product taken left to right, exactly as the Python column loop
//! does: the running product is kept as columns, and column j of P·L is
//! Σ_r P_r · L_{rj} over the nonzero entries of column j of L, in the order
//! they are listed. Only the precision differs (MPFR instead of `arb`), so
//! the caller checks that every result lies inside the `arb` ball of the
//! Python engine, or compares two precisions.

use rayon::prelude::*;
use rug::ops::CompleteRound;
use rug::{Assign, Float};

/// One nonzero entry (row, ρ(σ_g)_{rj}, ρ(σ_g⁻¹)_{rj}) of a column.
pub type Entry = (usize, Float, Float);

/// One block `J`: its weight `w_J` = \[J+1\], its dimension, and for each
/// generator index `g` the columns of the sparse pair (ρ(σ_g), ρ(σ_g⁻¹)).
pub struct Block {
    /// The quantum-dimension weight of the block.
    pub weight: Float,
    /// Block dimension d.
    pub dim: usize,
    /// `ops[g][j]` lists the nonzero entries of column j for generator g.
    pub ops: Vec<Vec<Vec<Entry>>>,
}

/// One letter: generator index g and the coefficients (c⁺, c⁻).
pub struct Letter {
    /// Generator index (0-indexed).
    pub g: usize,
    /// Coefficient of ρ(σ_g).
    pub cp: Float,
    /// Coefficient of ρ(σ_g⁻¹).
    pub cm: Float,
}

/// Σ_J w_J tr_J(Π letters) at `prec` bits. An empty word gives Σ_J w_J d_J.
///
/// # Panics
/// Panics if a letter names a generator absent from a block.
pub fn qtrace(blocks: &[Block], letters: &[Letter], prec: u32) -> Float {
    let mut tot = Float::with_val(prec, 0);
    for b in blocks {
        let d = b.dim;
        let mut cols: Option<Vec<Vec<Float>>> = None;
        for l in letters {
            let lsp = &b.ops[l.g];
            // entries of L = c⁺ ρ(σ) + c⁻ ρ(σ⁻¹), column by column
            let lcol: Vec<Vec<(usize, Float)>> = lsp
                .par_iter()
                .map(|col| {
                    col.iter()
                        .map(|(r, a, bb)| {
                            let t1 = (a * &l.cp).complete(prec);
                            let t2 = (bb * &l.cm).complete(prec);
                            (*r, t1 + t2)
                        })
                        .collect()
                })
                .collect();
            cols = Some(match cols {
                None => lcol
                    .into_par_iter()
                    .map(|col| {
                        let mut v: Vec<Float> = (0..d).map(|_| Float::with_val(prec, 0)).collect();
                        for (r, c) in col {
                            v[r] = c;
                        }
                        v
                    })
                    .collect(),
                Some(p) => lcol
                    .par_iter()
                    .map(|col| {
                        let mut acc: Vec<Float> = (0..d).map(|_| Float::with_val(prec, 0)).collect();
                        let mut tmp = Float::new(prec);
                        let mut first = true;
                        for (r, c) in col {
                            let pr = &p[*r];
                            if first {
                                for (a, x) in acc.iter_mut().zip(pr) {
                                    a.assign(x * c);
                                }
                                first = false;
                            } else {
                                for (a, x) in acc.iter_mut().zip(pr) {
                                    tmp.assign(x * c);
                                    *a += &tmp;
                                }
                            }
                        }
                        acc
                    })
                    .collect(),
            });
        }
        let tr = match &cols {
            None => Float::with_val(prec, d),
            Some(p) => {
                let mut s = Float::with_val(prec, 0);
                for (i, col) in p.iter().enumerate() {
                    s += &col[i];
                }
                s
            }
        };
        tot += (&b.weight * &tr).complete(prec);
    }
    tot
}

#[cfg(test)]
mod tests {
    use super::*;

    fn f(x: i32) -> Float {
        Float::with_val(64, x)
    }

    /// Two 2x2 blocks, word σ_0 σ_0⁻¹-mixed; checked against a hand product.
    #[test]
    fn tiny_product() {
        // block: dim 2, generator 0: ρ(σ) = [[1,2],[0,3]], ρ(σ⁻¹) = [[0,0],[1,0]]
        let col0 = vec![(0usize, f(1), f(0)), (1, f(0), f(1))];
        let col1 = vec![(0usize, f(2), f(0)), (1, f(3), f(0))];
        let b = Block { weight: f(2), dim: 2, ops: vec![vec![col0, col1]] };
        // L = 1·ρ(σ) + 1·ρ(σ⁻¹) = [[1,2],[1,3]];  L² = [[3,8],[4,11]], tr = 14, weighted 28
        let l = || Letter { g: 0, cp: f(1), cm: f(1) };
        let v = qtrace(&[b], &[l(), l()], 64);
        assert_eq!(v, 28);
    }
}
