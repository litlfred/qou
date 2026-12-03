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

/// Invert a square matrix by Gauss–Jordan, choosing a unit pivot in each column.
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

/// The Green function grounded at `r`: the inverse of the reduced Laplacian (row and column
/// `r` removed), extended by zero. `None` when no unit pivot is found.
///
/// lean-ref: qou:MathlibExt.Electrical.RNetwork.greenGround computes
pub fn green_ground<R: RingScalar>(m: &Mesh<R>, r: usize) -> Option<Vec<Vec<R>>> {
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
    let inv = invert(red)?;
    let mut g = vec![vec![R::zero(); n]; n];
    for (i, &x) in keep.iter().enumerate() {
        for (j, &y) in keep.iter().enumerate() {
            g[x][y] = inv[i][j].clone();
        }
    }
    Some(g)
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

}
