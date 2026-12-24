//! The tetrahedral fold ribbon (PR #11067) as a mesh.
//!
//! Tetrahedron `t` has vertices `{t, t+1, t+2, t+3}`. Consecutive tetrahedra share the face
//! `{t+1, t+2, t+3}`, tetrahedra two apart share the hinge `{t+2, t+3}`, and tetrahedra three
//! or more apart share nothing.

use gs_basis::scalar::RingScalar;

use crate::mesh::Mesh;

/// The face shared by tetrahedra `t` and `t + 1`.
///
/// lean-ref: qou:QOU.BraidsAndKnots.QTetFoldRibbon.shared computes
pub fn shared(t: usize) -> [usize; 3] {
    [t + 1, t + 2, t + 3]
}

/// The hinge shared by tetrahedra `t` and `t + 2`.
///
/// lean-ref: qou:QOU.BraidsAndKnots.QTetFoldRibbon.hinge computes
pub fn hinge(t: usize) -> [usize; 2] {
    [t + 2, t + 3]
}

/// The 1-skeleton of a ribbon of `k` tetrahedra (`k + 3` vertices), every edge of weight `w`.
/// An edge lying in several tetrahedra still has weight `w` once.
pub fn ribbon_mesh<R: RingScalar>(k: usize, w: &R) -> Mesh<R> {
    let n = if k == 0 { 0 } else { k + 3 };
    let mut m = Mesh::empty(n);
    for t in 0..k {
        for i in t..t + 4 {
            for j in i + 1..t + 4 {
                m.set_edge(i, j, w.clone());
            }
        }
    }
    m
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    #[test]
    fn ribbon_degrees() {
        type F = ZMod<101>;
        let m = ribbon_mesh(5, &F::one());
        assert_eq!(m.len(), 8);
        // Interior vertices lie in four tetrahedra and see 3 neighbours each side: degree 6.
        assert_eq!(m.degree(4), F::new(6));
        assert_eq!(m.degree(0), F::new(3));
        assert_eq!(shared(2), [3, 4, 5]);
        assert_eq!(hinge(2), [4, 5]);
    }
}
