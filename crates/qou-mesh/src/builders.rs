//! Mesh generators used by the simulators. These are drawing choices, not paper content.

use gs_basis::scalar::RingScalar;
use serde::{Deserialize, Serialize};

use crate::mesh::Mesh;

/// A rectangular grid of `cols * rows` vertices, nearest neighbours joined with weight `w`.
/// Vertex `(x, y)` has index `y * cols + x`.
pub fn grid<R: RingScalar>(cols: usize, rows: usize, w: &R) -> Mesh<R> {
    let mut m = Mesh::empty(cols * rows);
    for y in 0..rows {
        for x in 0..cols {
            let i = y * cols + x;
            if x + 1 < cols {
                m.set_edge(i, i + 1, w.clone());
            }
            if y + 1 < rows {
                m.set_edge(i, i + cols, w.clone());
            }
        }
    }
    m
}

/// A two-slit layout on a grid: a wall across row `wall_row` with openings at the given
/// column ranges (half-open `[lo, hi)`).
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct SlitLayout {
    /// Grid width.
    pub cols: usize,
    /// Grid height.
    pub rows: usize,
    /// The wall's row.
    pub wall_row: usize,
    /// Open column ranges in the wall, `[lo, hi)`.
    pub openings: Vec<(usize, usize)>,
}

impl SlitLayout {
    /// `true` when `(x, wall_row)` is blocked.
    pub fn blocked(&self, x: usize, y: usize) -> bool {
        y == self.wall_row && !self.openings.iter().any(|&(lo, hi)| (lo..hi).contains(&x))
    }

    /// The grid with every edge touching a blocked vertex removed.
    pub fn mesh<R: RingScalar>(&self, w: &R) -> Mesh<R> {
        let mut m = grid(self.cols, self.rows, w);
        for y in 0..self.rows {
            for x in 0..self.cols {
                if self.blocked(x, y) {
                    let i = y * self.cols + x;
                    for j in 0..m.len() {
                        m.set_edge(i, j, R::zero());
                    }
                }
            }
        }
        m
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    #[test]
    fn wall_cuts_edges() {
        type F = ZMod<101>;
        let s = SlitLayout { cols: 9, rows: 5, wall_row: 2, openings: vec![(2, 3), (6, 7)] };
        let m = s.mesh(&F::one());
        assert!(m.degree(2 * 9).is_zero());
        assert_eq!(m.degree(2 * 9 + 2), F::new(2));
    }
}
