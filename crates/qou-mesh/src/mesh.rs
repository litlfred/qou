//! Weighted graphs over a commutative ring, with the discrete quantum pressure.

use gs_basis::scalar::RingScalar;
use serde::{Deserialize, Serialize};

/// A finite vertex set `0..n` with edge weights `kappa[A][B]` in the ring `R`.
///
/// Weights need not be symmetric. The paper's statements that need symmetry (the Dirichlet
/// identity) say so; [`Mesh::is_symmetric`] checks it.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct Mesh<R> {
    n: usize,
    kappa: Vec<R>,
}

impl<R: RingScalar> Mesh<R> {
    /// The mesh on `n` vertices with all weights zero.
    pub fn empty(n: usize) -> Self {
        Self { n, kappa: vec![R::zero(); n * n] }
    }

    /// Build from a row-major `n * n` weight table.
    pub fn from_weights(n: usize, kappa: Vec<R>) -> Self {
        assert_eq!(kappa.len(), n * n, "weight table must be n*n");
        Self { n, kappa }
    }

    /// Number of vertices.
    pub fn len(&self) -> usize {
        self.n
    }

    /// `true` when there are no vertices.
    pub fn is_empty(&self) -> bool {
        self.n == 0
    }

    /// The weight `kappa_AB`.
    pub fn weight(&self, a: usize, b: usize) -> &R {
        &self.kappa[a * self.n + b]
    }

    /// Set `kappa_AB`.
    pub fn set_weight(&mut self, a: usize, b: usize, w: R) {
        self.kappa[a * self.n + b] = w;
    }

    /// Set `kappa_AB = kappa_BA = w`.
    pub fn set_edge(&mut self, a: usize, b: usize, w: R) {
        self.set_weight(a, b, w.clone());
        self.set_weight(b, a, w);
    }

    /// `true` when `kappa_AB = kappa_BA` for all `A, B`.
    pub fn is_symmetric(&self) -> bool {
        (0..self.n).all(|a| (0..self.n).all(|b| self.weight(a, b) == self.weight(b, a)))
    }

    /// The neighbours of `a` (vertices with non-zero weight from `a`).
    pub fn neighbours(&self, a: usize) -> impl Iterator<Item = usize> + '_ {
        (0..self.n).filter(move |&b| !self.weight(a, b).is_zero())
    }

    /// The degree `D_A = sum_B kappa_AB`, self-weight included. When `kappa_AA = 0` it equals
    /// the Lean `degree`, which sums over `B != A`.
    pub fn degree(&self, a: usize) -> R {
        (0..self.n).fold(R::zero(), |acc, b| acc.add_val(self.weight(a, b)))
    }

    /// The graph Laplacian `(Delta a)_A = sum_B kappa_AB (a_B - a_A)`.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.DiscreteQuantumPressure.lap computes
    pub fn laplacian(&self, a: &[R]) -> Vec<R> {
        assert_eq!(a.len(), self.n);
        (0..self.n)
            .map(|i| {
                (0..self.n).fold(R::zero(), |acc, j| {
                    acc.add_val(&self.weight(i, j).mul_val(&a[j].sub_val(&a[i])))
                })
            })
            .collect()
    }

    /// The discrete quantum pressure `Q_A(a) = -(Delta a)_A / a_A`.
    ///
    /// The paper defines it over a field with `a_A != 0`. Over a general commutative ring this
    /// returns `Some` exactly where `a_A` is a unit, and there it agrees with the field formula
    /// in any field the ring maps into. Where `a_A` is not a unit the entry is `None`: the
    /// pressure is not defined there, and the simulators draw such sites as "no pressure".
    ///
    /// lean-ref: qou:QOU.FluidDynamics.DiscreteQuantumPressure.qp computes
    pub fn pressure(&self, a: &[R]) -> Vec<Option<R>> {
        let lap = self.laplacian(a);
        lap.iter()
            .zip(a)
            .map(|(l, ai)| ai.try_inv().map(|inv| l.neg_val().mul_val(&inv)))
            .collect()
    }

    /// The Dirichlet energy `sum_{A,B} kappa_AB (a_A - a_B)^2`.
    ///
    /// For symmetric weights it equals `2 sum_A a_A^2 Q_A(a)` (part (c) of the pressure
    /// proposition); [`Mesh::pressure_energy_twice`] computes the right side.
    pub fn dirichlet_energy(&self, a: &[R]) -> R {
        let mut acc = R::zero();
        for i in 0..self.n {
            for j in 0..self.n {
                let d = a[i].sub_val(&a[j]);
                acc = acc.add_val(&self.weight(i, j).mul_val(&d.mul_val(&d)));
            }
        }
        acc
    }

    /// `2 sum_A a_A^2 Q_A(a)`, written as `-2 sum_A a_A (Delta a)_A` so that it is defined at
    /// every site, units or not.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.DiscreteQuantumPressure.two_mul_sum_sq_qp computes
    pub fn pressure_energy_twice(&self, a: &[R]) -> R {
        let lap = self.laplacian(a);
        let s = a.iter().zip(&lap).fold(R::zero(), |acc, (x, l)| acc.add_val(&x.mul_val(l)));
        R::from_i64(-2).mul_val(&s)
    }

    /// Star-mesh elimination of vertex `v`: the mesh on the other vertices with weights
    /// `kappa_AB + kappa_Av kappa_vB / D_v`, `D_v = sum_{C != v} kappa_vC`.
    ///
    /// Returns `None` when `D_v` is not a unit. Vertices after `v` are renumbered down by one.
    /// When `(Delta a)_v = 0`, the Laplacian and the pressure at every other vertex are unchanged
    /// (part (g) of the pressure proposition).
    ///
    /// lean-ref: qou:MathlibExt.Electrical.starMesh computes
    pub fn star_mesh(&self, v: usize) -> Option<Mesh<R>> {
        // `D_v` excludes the self weight, as `MathlibExt.Electrical.degree` does.
        let dinv = self.degree(v).sub_val(self.weight(v, v)).try_inv()?;
        let keep: Vec<usize> = (0..self.n).filter(|&i| i != v).collect();
        let m = keep.len();
        let mut out = Mesh::empty(m);
        for (ii, &a) in keep.iter().enumerate() {
            for (jj, &b) in keep.iter().enumerate() {
                let w = self
                    .weight(a, b)
                    .add_val(&self.weight(a, v).mul_val(self.weight(v, b)).mul_val(&dinv));
                out.set_weight(ii, jj, w);
            }
        }
        Some(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;
    use num_rational::BigRational;

    type F = ZMod<101>;

    fn path(n: usize) -> Mesh<F> {
        let mut m = Mesh::empty(n);
        for i in 0..n - 1 {
            m.set_edge(i, i + 1, F::one());
        }
        m
    }

    #[test]
    fn pressure_is_scale_invariant() {
        let m = path(5);
        let a: Vec<F> = [3, 7, 2, 9, 4].iter().map(|&x| F::new(x)).collect();
        let c = F::new(17);
        let ca: Vec<F> = a.iter().map(|x| x.mul_val(&c)).collect();
        assert_eq!(m.pressure(&a), m.pressure(&ca));
    }

    #[test]
    fn dirichlet_identity_symmetric() {
        let m = path(6);
        let a: Vec<F> = [3, 7, 2, 9, 4, 1].iter().map(|&x| F::new(x)).collect();
        assert_eq!(m.dirichlet_energy(&a), m.pressure_energy_twice(&a));
    }

    #[test]
    fn stationary_balance() {
        // A constant amplitude on a path: Laplacian zero, pressure zero everywhere.
        let m = path(4);
        let a = vec![F::new(5); 4];
        assert!(m.pressure(&a).iter().all(|q| q == &Some(F::zero())));
    }

    #[test]
    fn star_mesh_keeps_pressure() {
        // Triangle plus a pendant hub; make the hub harmonic and eliminate it.
        type Q = BigRational;
        let q = |n: i64| Q::from_i64(n);
        let mut m: Mesh<Q> = Mesh::empty(4);
        m.set_edge(0, 1, q(2));
        m.set_edge(1, 2, q(3));
        m.set_edge(0, 3, q(1));
        m.set_edge(1, 3, q(1));
        m.set_edge(2, 3, q(1));
        // a_3 = mean of neighbours (unit weights) makes (Delta a)_3 = 0.
        let a = vec![q(1), q(4), q(7), q(4)];
        assert!(m.laplacian(&a)[3].is_zero());
        assert!(m.weight(3, 3).is_zero());
        let reduced = m.star_mesh(3).unwrap();
        let before = m.pressure(&a);
        let after = reduced.pressure(&a[..3]);
        assert_eq!(&before[..3], &after[..]);
    }

    #[test]
    fn non_unit_amplitude_has_no_pressure() {
        type R12 = ZMod<12>;
        let mut m: Mesh<R12> = Mesh::empty(2);
        m.set_edge(0, 1, R12::one());
        let a = vec![R12::new(4), R12::new(5)];
        let p = m.pressure(&a);
        assert!(p[0].is_none());
        assert!(p[1].is_some());
    }
}
