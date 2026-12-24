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

/// The complete graph `K_n` with every edge weight `w` (`K_4` is the tetrahedron).
pub fn complete<R: RingScalar>(n: usize, w: &R) -> Mesh<R> {
    let mut m = Mesh::empty(n);
    for a in 0..n {
        for b in a + 1..n {
            m.set_edge(a, b, w.clone());
        }
    }
    m
}

/// The four neighbours of each vertex of the Bring map `{5,4}` graph (30 vertices).
///
/// lean-ref: qou:QOU.Brings.DiscreteSunset.nbrT defines
pub const BRING_NBR: [[usize; 4]; 30] = [
    [6, 15, 22, 24], [7, 17, 28, 18], [8, 21, 16, 25], [9, 23, 26, 12], [10, 27, 14, 19],
    [11, 29, 20, 13], [0, 12, 20, 27], [1, 13, 26, 21], [2, 18, 14, 29], [3, 19, 28, 15],
    [4, 24, 16, 23], [5, 25, 22, 17], [3, 6, 18, 25], [5, 7, 24, 19], [4, 20, 8, 28],
    [0, 21, 29, 9], [2, 26, 10, 22], [1, 27, 23, 11], [1, 8, 12, 24], [4, 9, 25, 13],
    [5, 14, 6, 26], [2, 15, 27, 7], [0, 28, 11, 16], [3, 29, 17, 10], [0, 10, 13, 18],
    [2, 11, 19, 12], [3, 16, 7, 20], [4, 17, 21, 6], [1, 22, 9, 14], [5, 23, 15, 8],
];

/// The Bring map graph with every edge weight `w`.
pub fn bring_graph<R: RingScalar>(w: &R) -> Mesh<R> {
    let mut m = Mesh::empty(30);
    for (a, row) in BRING_NBR.iter().enumerate() {
        for &b in row {
            m.set_edge(a, b, w.clone());
        }
    }
    m
}
