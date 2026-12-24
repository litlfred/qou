//! Kirchhoff networks over a commutative ring: currents, grounded Green function,
//! potentials, effective resistance, Foster's theorem and Kron reduction.
//!
//! A [`Mesh`] is read as an electrical network with conductance `c(x, y) = kappa_xy`.
//! Everything is exact ring arithmetic; nothing is rounded. Over a ring that is not a field
//! the grounded Green function exists when the reduced Laplacian is a unit; this module finds
//! its inverse by Gauss–Jordan with unit pivots and returns `None` when no unit pivot appears
//! (which can happen over a non-field even when the determinant is a unit).

use crate::mesh::Mesh;
use gs_basis::scalar::RingScalar;

/// The Kirchhoff Laplacian `(Delta phi)(x) = sum_y c(x,y) (phi x - phi y)`.
///
/// This is minus the pressure-side Laplacian [`Mesh::laplacian`].
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.lap computes
pub fn kirchhoff_lap<R: RingScalar>(m: &Mesh<R>, phi: &[R]) -> Vec<R> {
    (0..m.len())
        .map(|x| {
            let mut s = R::zero();
            for y in 0..m.len() {
                s = s.add_val(&m.weight(x, y).mul_val(&phi[x].sub_val(&phi[y])));
            }
            s
        })
        .collect()
}

/// Ohm's law: the current from `x` to `y` is `c(x,y) (phi x - phi y)`.
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.current computes
pub fn current<R: RingScalar>(m: &Mesh<R>, phi: &[R], x: usize, y: usize) -> R {
    m.weight(x, y).mul_val(&phi[x].sub_val(&phi[y]))
}

/// Sequential Schur (Kron) elimination of a square matrix in one order, with the same pivot
/// rule as Gauss–Jordan: in column `col`, the first row at or below `col` whose entry is a unit.
///
/// Eliminating the leading variable replaces the trailing block by its Schur complement
/// `A22 - A21 A11^-1 A12`; doing so for every column leaves `P A = L U`. From it come, at once:
/// the inverse `U^-1 L^-1 P` (every Green-function entry) and the determinant
/// `sign(P) * prod(pivots)`. `None` exactly when Gauss–Jordan with unit pivots would give
/// `None` (the trailing blocks evolve identically in both).
fn eliminate<R: RingScalar>(mut a: Vec<Vec<R>>, want_inverse: bool) -> Option<(Option<Vec<Vec<R>>>, R)> {
    let n = a.len();
    let mut perm: Vec<usize> = (0..n).collect();
    let mut pinvs: Vec<R> = Vec::with_capacity(n);
    let mut det = R::one();
    let mut odd = false;
    for col in 0..n {
        let (piv, pinv) = (col..n).find_map(|r| a[r][col].try_inv().map(|u| (r, u)))?;
        if piv != col {
            a.swap(col, piv);
            perm.swap(col, piv);
            odd = !odd;
        }
        det = det.mul_val(&a[col][col]);
        for r in col + 1..n {
            if a[r][col].is_zero() {
                continue;
            }
            let f = a[r][col].mul_val(&pinv);
            for j in col + 1..n {
                if a[col][j].is_zero() {
                    continue;
                }
                let t = f.mul_val(&a[col][j]);
                a[r][j] = a[r][j].sub_val(&t);
            }
            a[r][col] = f; // multiplier L[r][col]
        }
        pinvs.push(pinv);
    }
    if odd {
        det = det.neg_val();
    }
    if !want_inverse {
        return Some((None, det));
    }
    // L^-1 (unit lower): Linv[i][j] = -sum_{k=j}^{i-1} L[i][k] Linv[k][j].
    let mut linv: Vec<Vec<R>> = vec![vec![R::zero(); n]; n];
    for j in 0..n {
        linv[j][j] = R::one();
        for i in j + 1..n {
            let mut s = R::zero();
            for k in j..i {
                if !a[i][k].is_zero() && !linv[k][j].is_zero() {
                    s = s.add_val(&a[i][k].mul_val(&linv[k][j]));
                }
            }
            linv[i][j] = s.neg_val();
        }
    }
    // U^-1 (upper): Uinv[i][i] = pinv_i, Uinv[i][j] = -pinv_i sum_{k=i+1}^{j} U[i][k] Uinv[k][j].
    let mut uinv: Vec<Vec<R>> = vec![vec![R::zero(); n]; n];
    for i in (0..n).rev() {
        uinv[i][i] = pinvs[i].clone();
        for j in i + 1..n {
            let mut s = R::zero();
            for k in i + 1..=j {
                if !a[i][k].is_zero() && !uinv[k][j].is_zero() {
                    s = s.add_val(&a[i][k].mul_val(&uinv[k][j]));
                }
            }
            uinv[i][j] = s.mul_val(&pinvs[i]).neg_val();
        }
    }
    // inv = U^-1 L^-1 P: column perm[k] of inv is column k of M = U^-1 L^-1.
    let mut inv: Vec<Vec<R>> = vec![vec![R::zero(); n]; n];
    for i in 0..n {
        for k in 0..n {
            let mut s = R::zero();
            for t in i.max(k)..n {
                if !uinv[i][t].is_zero() && !linv[t][k].is_zero() {
                    s = s.add_val(&uinv[i][t].mul_val(&linv[t][k]));
                }
            }
            inv[i][perm[k]] = s;
        }
    }
    Some((Some(inv), det))
}

/// The inverse of a square matrix by the same sequential Schur elimination, or `None` when no
/// unit pivot is found. Used for the screened (shunted) networks of [`crate::aether`].
pub fn matrix_inverse<R: RingScalar>(a: Vec<Vec<R>>) -> Option<Vec<Vec<R>>> {
    eliminate(a, true)?.0
}

/// The reduced Laplacian (row and column `r` removed) and the kept indices.
fn reduced_laplacian<R: RingScalar>(m: &Mesh<R>, r: usize) -> (Vec<usize>, Vec<Vec<R>>) {
    let n = m.len();
    let keep: Vec<usize> = (0..n).filter(|&i| i != r).collect();
    let red: Vec<Vec<R>> = keep
        .iter()
        .map(|&x| {
            keep.iter()
                .map(|&y| {
                    if x == y {
                        m.degree(x).sub_val(m.weight(x, x))
                    } else {
                        m.weight(x, y).neg_val()
                    }
                })
                .collect()
        })
        .collect();
    (keep, red)
}

/// The Green function grounded at `r`: the inverse of the reduced Laplacian (row and column
/// `r` removed), extended by zero. `None` when no unit pivot is found.
///
/// Computed by one sequential Schur elimination (see [`green_ground_det`]).
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.greenGround computes
pub fn green_ground<R: RingScalar>(m: &Mesh<R>, r: usize) -> Option<Vec<Vec<R>>> {
    green_ground_det(m, r).map(|(g, _)| g)
}

/// The grounded Green function together with the determinant of the reduced Laplacian, from
/// the same elimination. The determinant is the product of the elimination pivots (times the
/// sign of the row permutation); by the Kirchhoff matrix-tree theorem it is the weighted
/// spanning-tree count of the network, whichever vertex is grounded.
pub fn green_ground_det<R: RingScalar>(m: &Mesh<R>, r: usize) -> Option<(Vec<Vec<R>>, R)> {
    let n = m.len();
    let (keep, red) = reduced_laplacian(m, r);
    let (inv, det) = eliminate(red, true)?;
    let inv = inv?;
    let mut g = vec![vec![R::zero(); n]; n];
    for (i, &x) in keep.iter().enumerate() {
        for (j, &y) in keep.iter().enumerate() {
            g[x][y] = inv[i][j].clone();
        }
    }
    Some((g, det))
}

/// The weighted spanning-tree count `sum_T prod_{e in T} c(e)` (Kirchhoff's matrix-tree
/// theorem): the determinant of the Laplacian with vertex `r` removed, as the product of the
/// Schur pivots. Forward elimination only, about a third of the work of the Green function.
/// `None` when no unit pivot is found. Self-loops do not enter (they cancel in the Laplacian).
pub fn spanning_tree_weight<R: RingScalar>(m: &Mesh<R>, r: usize) -> Option<R> {
    let (_, red) = reduced_laplacian(m, r);
    eliminate(red, false).map(|(_, d)| d)
}

/// The potential when a unit current enters at `source` and leaves at the grounded `sink`:
/// `phi(y) = G(y, source)` with `G` grounded at `sink`, so `Delta phi = 1` at the source and
/// `0` at every other vertex except the sink.
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.greenGround_spec computes
pub fn unit_current_potential<R: RingScalar>(
    m: &Mesh<R>,
    source: usize,
    sink: usize,
) -> Option<Vec<R>> {
    let g = green_ground(m, sink)?;
    Some((0..m.len()).map(|y| g[y][source].clone()).collect())
}

/// `R(x, y) = G(x,x) + G(y,y) - G(x,y) - G(y,x)` from a grounded Green function.
pub fn resistance<R: RingScalar>(g: &[Vec<R>], x: usize, y: usize) -> R {
    g[x][x].add_val(&g[y][y]).sub_val(&g[x][y]).sub_val(&g[y][x])
}

/// Foster's sum `sum_{x,y} c(x,y) R(x,y)`, which the paper proves equals `2 (|V| - 1)`
/// whenever the reduced Laplacian is a unit. Returns `(sum, 2 (|V| - 1))`.
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.foster_of_unit computes
pub fn foster_check<R: RingScalar>(m: &Mesh<R>, g: &[Vec<R>]) -> (R, R) {
    let n = m.len();
    let mut s = R::zero();
    for x in 0..n {
        for y in 0..n {
            s = s.add_val(&m.weight(x, y).mul_val(&resistance(g, x, y)));
        }
    }
    (s, R::from_i64(2 * (n as i64 - 1)))
}

/// Kron reduction onto the first `keep` vertices by eliminating the others one at a time
/// with [`Mesh::star_mesh`], last vertex first. `None` if some elimination meets a non-unit.
///
/// The paper proves that exact Kron reduction keeps every effective resistance between the
/// kept vertices.
///
/// lean-ref: qou:MathlibExt.Electrical.Network.effRes_refine approximates
pub fn kron_reduce<R: RingScalar>(m: &Mesh<R>, keep: usize) -> Option<Mesh<R>> {
    let mut cur = m.clone();
    while cur.len() > keep {
        cur = cur.star_mesh(cur.len() - 1)?;
    }
    Some(cur)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::builders::{bring_graph, complete};
    use crate::ZMod;
    use num_rational::BigRational;

    /// Reference Gauss–Jordan inverse, kept as the oracle the elimination is tested against.
    fn invert<R: RingScalar>(mut a: Vec<Vec<R>>) -> Option<Vec<Vec<R>>> {
        let n = a.len();
        let mut inv: Vec<Vec<R>> = (0..n)
            .map(|i| (0..n).map(|j| if i == j { R::one() } else { R::zero() }).collect())
            .collect();
        for col in 0..n {
            let (piv, pinv) = (col..n).find_map(|r| a[r][col].try_inv().map(|u| (r, u)))?;
            a.swap(col, piv);
            inv.swap(col, piv);
            for j in 0..n {
                a[col][j] = a[col][j].mul_val(&pinv);
                inv[col][j] = inv[col][j].mul_val(&pinv);
            }
            for r in 0..n {
                if r != col && !a[r][col].is_zero() {
                    let f = a[r][col].clone();
                    for j in 0..n {
                        let t = f.mul_val(&a[col][j]);
                        a[r][j] = a[r][j].sub_val(&t);
                        let t = f.mul_val(&inv[col][j]);
                        inv[r][j] = inv[r][j].sub_val(&t);
                    }
                }
            }
        }
        Some(inv)
    }

    fn q(n: i64, d: i64) -> BigRational {
        BigRational::new(n.into(), d.into())
    }

    #[test]
    fn bring_edge_resistance_is_29_over_60() {
        let m: Mesh<BigRational> = bring_graph(&<BigRational as RingScalar>::one());
        let g = green_ground(&m, 0).unwrap();
        for x in 0..30 {
            for y in m.neighbours(x).collect::<Vec<_>>() {
                assert_eq!(resistance(&g, x, y), q(29, 60));
            }
        }
        let (s, t) = foster_check(&m, &g);
        assert_eq!(s, t);
        assert_eq!(s, q(58, 1));
    }

    #[test]
    fn bring_foster_mod_p() {
        type F = ZMod<101>;
        let m: Mesh<F> = bring_graph(&F::one());
        let g = green_ground(&m, 0).unwrap();
        let (s, t) = foster_check(&m, &g);
        assert_eq!(s, t);
        assert_eq!(resistance(&g, 0, 6), F::new(29).mul_val(&F::new(60).try_inv().unwrap()));
    }

    #[test]
    fn unit_current_obeys_kcl() {
        let m: Mesh<BigRational> = complete(4, &<BigRational as RingScalar>::one());
        let phi = unit_current_potential(&m, 1, 3).unwrap();
        let l = kirchhoff_lap(&m, &phi);
        assert_eq!(l[1], <BigRational as RingScalar>::one());
        assert_eq!(l[0], <BigRational as RingScalar>::zero());
        assert_eq!(l[2], <BigRational as RingScalar>::zero());
        let out: BigRational = (0..4).map(|y| current(&m, &phi, 1, y)).fold(<BigRational as RingScalar>::zero(), |a, b| a + b);
        assert_eq!(out, <BigRational as RingScalar>::one());
    }

    #[test]
    fn kron_keeps_resistance() {
        let m: Mesh<BigRational> = bring_graph(&<BigRational as RingScalar>::one());
        let k = kron_reduce(&m, 10).unwrap();
        let g = green_ground(&m, 0).unwrap();
        let gk = green_ground(&k, 0).unwrap();
        for x in 0..10 {
            for y in 0..10 {
                assert_eq!(resistance(&g, x, y), resistance(&gk, x, y));
            }
        }
    }

    /// Weighted spanning-tree count by brute force over edge subsets (tiny graphs).
    fn brute_trees(n: usize, edges: &[(usize, usize, i64)]) -> i64 {
        let mut total = 0;
        for mask in 0u32..(1 << edges.len()) {
            if mask.count_ones() as usize != n - 1 {
                continue;
            }
            let mut comp: Vec<usize> = (0..n).collect();
            let mut w = 1;
            let mut ok = true;
            for (k, &(a, b, c)) in edges.iter().enumerate() {
                if mask >> k & 1 == 1 {
                    let (ca, cb) = (comp[a], comp[b]);
                    if ca == cb {
                        ok = false;
                        break;
                    }
                    for x in comp.iter_mut() {
                        if *x == cb {
                            *x = ca;
                        }
                    }
                    w *= c;
                }
            }
            if ok {
                total += w;
            }
        }
        total
    }

    fn weighted(n: usize, edges: &[(usize, usize, i64)]) -> Mesh<BigRational> {
        let mut m = Mesh::empty(n);
        for &(a, b, c) in edges {
            m.set_edge(a, b, q(c, 1));
        }
        m
    }

    #[test]
    fn tree_weight_matches_matrix_tree_and_brute_force() {
        // K4 has 16 spanning trees (Cayley); a weighted graph vs brute force.
        let k4: Mesh<BigRational> = complete(4, &<BigRational as RingScalar>::one());
        assert_eq!(spanning_tree_weight(&k4, 0).unwrap(), q(16, 1));
        let edges = [(0, 1, 2), (1, 2, 3), (2, 3, 5), (3, 0, 7), (0, 2, 11), (1, 3, 13), (3, 4, 17), (4, 0, 19)];
        let m = weighted(5, &edges);
        let want = q(brute_trees(5, &edges), 1);
        for r in 0..5 {
            assert_eq!(spanning_tree_weight(&m, r).unwrap(), want, "ground {r}");
            let (g, d) = green_ground_det(&m, r).unwrap();
            assert_eq!(d, want);
            assert_eq!(g, green_ground(&m, r).unwrap());
        }
    }

    #[test]
    fn bring_tree_weight_is_grounding_independent() {
        let m: Mesh<BigRational> = bring_graph(&<BigRational as RingScalar>::one());
        let d0 = spanning_tree_weight(&m, 0).unwrap();
        assert!(d0 > q(0, 1));
        assert_eq!(spanning_tree_weight(&m, 17).unwrap(), d0);
    }

    #[test]
    fn elimination_agrees_with_gauss_jordan() {
        let m: Mesh<BigRational> = bring_graph(&<BigRational as RingScalar>::one());
        for r in [0usize, 5] {
            let (keep, red) = reduced_laplacian(&m, r);
            let inv = invert(red).unwrap();
            let g = green_ground(&m, r).unwrap();
            for (i, &x) in keep.iter().enumerate() {
                for (j, &y) in keep.iter().enumerate() {
                    assert_eq!(g[x][y], inv[i][j]);
                }
            }
        }
        // Mod p, where a zero diagonal pivot forces a row swap, and a singular matrix gives None.
        type F = ZMod<7>;
        let mut mm: Mesh<F> = Mesh::empty(5);
        for (a, b, c) in [(0, 1, 3), (1, 2, 4), (2, 3, 2), (3, 4, 5), (4, 0, 1), (1, 3, 6)] {
            mm.set_edge(a, b, F::new(c));
        }
        for r in 0..5 {
            assert_eq!(green_ground(&mm, r), {
                let (keep, red2) = reduced_laplacian(&mm, r);
                invert(red2).map(|inv| {
                    let mut g = vec![vec![F::zero(); 5]; 5];
                    for (i, &x) in keep.iter().enumerate() {
                        for (j, &y) in keep.iter().enumerate() {
                            g[x][y] = inv[i][j].clone();
                        }
                    }
                    g
                })
            });
        }
        let disconnected: Mesh<BigRational> = Mesh::empty(3);
        assert!(green_ground(&disconnected, 0).is_none());
        assert!(spanning_tree_weight(&disconnected, 0).is_none());
    }

    #[test]
    fn swap_sign_is_tracked() {
        // Over Z/7 a path 0-1-2 with grounding at 2 and weights making the first diagonal
        // pivot a non-unit exercises the swap branch; det must still equal the tree weight.
        type F = ZMod<7>;
        let mut m: Mesh<F> = Mesh::empty(4);
        for (a, b, c) in [(0, 1, 3), (1, 2, 4), (2, 3, 2), (0, 3, 4), (0, 2, 1)] {
            m.set_edge(a, b, F::new(c));
        }
        let edges = [(0, 1, 3), (1, 2, 4), (2, 3, 2), (0, 3, 4), (0, 2, 1)];
        let want = brute_trees(4, &edges).rem_euclid(7);
        for r in 0..4 {
            assert_eq!(spanning_tree_weight(&m, r), Some(F::new(want as _)));
        }
    }

    /// Timing, run with `cargo test --release -- --ignored --nocapture`.
    #[test]
    #[ignore]
    fn timing_grid_elimination_vs_gauss_jordan() {
        use std::time::Instant;
        let m: Mesh<BigRational> = crate::builders::grid(8, 8, &<BigRational as RingScalar>::one());
        let (_, red) = reduced_laplacian(&m, 0);
        let t = Instant::now();
        let a = invert(red).unwrap();
        let t_gj = t.elapsed();
        let t = Instant::now();
        let (g, d) = green_ground_det(&m, 0).unwrap();
        let t_el = t.elapsed();
        let t = Instant::now();
        let d2 = spanning_tree_weight(&m, 0).unwrap();
        let t_tw = t.elapsed();
        assert_eq!(d, d2);
        assert_eq!(g[1][1], a[0][0]);
        println!("64-vertex grid: gauss-jordan {t_gj:?}, elimination {t_el:?}, tree weight only {t_tw:?}");
    }
}
