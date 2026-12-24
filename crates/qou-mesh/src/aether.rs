//! The aether network, its forced shunt, and the field-sum quantum pressure of a particle
//! configuration, for the simulators.
//!
//! What is proved, and where:
//! - The aether network of a generator `X` is its fusion graph (vertices the simple objects
//!   `V_0, V_1, ...` of `U_q(sl_2)`, weights the fusion multiplicities), and the shunt that makes
//!   empty aether (the quantum dimensions) source-free in the bulk is forced:
//!   `m^2 = dim_q X - dim X`. For `X = V_1` that is `[2]_q - 2 = q^{-1} (q - 1)^2`, and the unit
//!   object `V_0` is then the only source (`prop:aether-shunt-forced`, Lean
//!   `QOU.FluidDynamics.AetherNetworkShunt`, merged in #13077). The general generator `V_k`,
//!   `m^2 = [k+1] - (k+1)` with wall sources `-(k - n)[n+1]` for `n < k`, is on open PR #13152.
//! - The field-sum pressure of a configuration of signed sources `J` is the solution `P` of
//!   `(-Delta + m^2) P = J`, and its Madelung pressure is `Q_A(P) = J_A P_A^{-1} - m^2`: `-m^2`
//!   wherever there is no particle (`prop:field-sum-quantum-pressure`, open PR #12980). So the
//!   pressure here is computed from the configuration, not set by a coefficient.
//! - Kron elimination of an interior that carries sources is exact: the reduced network with
//!   the effective charges gives the same pressure on the kept vertices (PR #12980 part (e)).
//!   That is the finite form of the Kron limit and of observer duality in #13145: an observer
//!   who keeps fewer levels sees the same values on what they keep.
//!
//! What is NOT captured, and the page says so (commutativity audit, 2026-12-07): every
//! conductance here is a commuting scalar, so this is the abelian shadow of the Kron limit,
//! and the braiding `R` is not used. Pending PR #13145 has Lean for both in the theory
//! (`MathlibExt/BlockSchurDirichlet.lean`: trace property for PSD block conductances;
//! `CompactQuantumMetrics/OqSU2RForm.lean`: the R-form on O_q(SU(2))); this engine does not
//! compute them. Still open: a single tower index orders events that may be spacelike.
//! Particles enter only linearly, through their charges.
//!
//! defined-in: prop:aether-shunt-forced

use gs_basis::scalar::RingScalar;
use serde::{Deserialize, Serialize};

use crate::mesh::Mesh;
use crate::network::matrix_inverse;

/// The quantum integers `[0], [1], ..., [len - 1]` from `[0] = 0`, `[1] = 1`,
/// `[n + 1] = [2][n] - [n - 1]`, with `[2] = q + q^{-1}`. `None` when `q` is not a unit.
/// So `[n + 1]` is the quantum dimension of `V_n`; at `q = 1` it is `n + 1`.
pub fn quantum_integers<R: RingScalar>(q: &R, len: usize) -> Option<Vec<R>> {
    let two_q = q.add_val(&q.try_inv()?);
    let mut out: Vec<R> = Vec::with_capacity(len);
    for n in 0..len {
        let v = match n {
            0 => R::zero(),
            1 => R::one(),
            _ => two_q.mul_val(&out[n - 1]).sub_val(&out[n - 2]),
        };
        out.push(v);
    }
    Some(out)
}

/// The quantum dimensions `d_n = [n + 1]` of `V_0, ..., V_{levels - 1}`: empty aether.
pub fn quantum_dims<R: RingScalar>(q: &R, levels: usize) -> Option<Vec<R>> {
    Some(quantum_integers(q, levels + 1)?.into_iter().skip(1).collect())
}

/// The forced shunt of the generator `V_k`: `m^2 = dim_q V_k - dim V_k = [k + 1] - (k + 1)`.
/// For `k = 1` it is `[2] - 2 = q^{-1}(q - 1)^2`; it is `0` at `q = 1`. `None` when `q` is not
/// a unit.
///
/// lean-ref: qou:QOU.FluidDynamics.AetherNetworkShunt.sl2_shunt computes
pub fn forced_shunt<R: RingScalar>(q: &R, k: usize) -> Option<R> {
    let qi = quantum_integers(q, k + 2)?;
    Some(qi[k + 1].sub_val(&R::from_i64(k as i64 + 1)))
}

/// The fusion graph of `V_k` on the levels `V_0, ..., V_{levels - 1}`: `V_n` joins `V_m` when
/// `V_m` occurs in `V_k (x) V_n`, that is `|n - k| <= m <= n + k` and `m = n + k (mod 2)`
/// (Clebsch–Gordan, generic `q`). For `k = 1` it is the half-line `V_0 - V_1 - V_2 - ...`.
/// Every multiplicity is `0` or `1`. For even `k` there are self-loops (`m = n`); they do not
/// enter the Laplacian.
pub fn fusion_graph<R: RingScalar>(k: usize, levels: usize) -> Mesh<R> {
    let mut m = Mesh::empty(levels);
    for n in 0..levels {
        let lo = n.abs_diff(k);
        let mut j = lo;
        while j <= n + k && j < levels {
            m.set_weight(n, j, R::one());
            j += 2;
        }
    }
    m
}

/// A network with a shunt to ground at every vertex: the operator `L + m^2`, `L = -Delta`.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct ScreenedNetwork<R> {
    /// Conductances.
    pub mesh: Mesh<R>,
    /// Shunt (conductance to ground) at each vertex.
    pub shunt: Vec<R>,
}

impl<R: RingScalar> ScreenedNetwork<R> {
    /// The network `mesh` with no shunt.
    pub fn unshunted(mesh: Mesh<R>) -> Self {
        let n = mesh.len();
        Self { mesh, shunt: vec![R::zero(); n] }
    }

    /// Number of vertices.
    pub fn len(&self) -> usize {
        self.mesh.len()
    }

    /// `true` when there are no vertices.
    pub fn is_empty(&self) -> bool {
        self.mesh.is_empty()
    }

    /// `((L + m^2) a)_A = sum_B kappa_AB (a_A - a_B) + m^2_A a_A`: the sources of `a`.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.AetherNetworkShunt.shuntedOp computes
    pub fn apply(&self, a: &[R]) -> Vec<R> {
        self.mesh
            .laplacian(a)
            .iter()
            .zip(a)
            .zip(&self.shunt)
            .map(|((l, x), s)| s.mul_val(x).sub_val(l))
            .collect()
    }

    /// The matrix of `L + m^2`.
    pub fn matrix(&self) -> Vec<Vec<R>> {
        let n = self.len();
        (0..n)
            .map(|a| {
                (0..n)
                    .map(|b| {
                        if a == b {
                            let off = self.mesh.degree(a).sub_val(self.mesh.weight(a, a));
                            off.add_val(&self.shunt[a])
                        } else {
                            self.mesh.weight(a, b).neg_val()
                        }
                    })
                    .collect()
            })
            .collect()
    }

    /// The Green function `G = (L + m^2)^{-1}`, or `None` when no unit pivot is found.
    pub fn green(&self) -> Option<Vec<Vec<R>>> {
        matrix_inverse(self.matrix())
    }

    /// The field-sum pressure of the configuration `j`: the solution `P` of
    /// `(L + m^2) P = J`, that is `P = G J`. `None` when `L + m^2` has no unit-pivot inverse.
    pub fn field_sum(&self, j: &[R]) -> Option<Vec<R>> {
        let g = self.green()?;
        Some(
            g.iter()
                .map(|row| row.iter().zip(j).fold(R::zero(), |acc, (x, y)| acc.add_val(&x.mul_val(y))))
                .collect(),
        )
    }

    /// The Madelung pressure `Q_A(P) = -(Delta P)_A / P_A` where `P_A` is a unit. When
    /// `(L + m^2) P = J` it equals `J_A P_A^{-1} - m^2_A`, so `-m^2_A` off the particles.
    pub fn pressure(&self, p: &[R]) -> Vec<Option<R>> {
        self.mesh.pressure(p)
    }

    /// Kron-eliminate vertex `v` from the network carrying sources `j`: the Schur complement
    /// of `L + m^2` and the effective charges `J_a - M_av M_vv^{-1} J_v`. The result is again a
    /// screened network (off-diagonal entries give conductances, row sums give shunts).
    /// Vertices after `v` move down by one. `None` when `M_vv` is not a unit.
    pub fn eliminate(&self, v: usize, j: &[R]) -> Option<(Self, Vec<R>)> {
        let m = self.matrix();
        let pinv = m[v][v].try_inv()?;
        let keep: Vec<usize> = (0..self.len()).filter(|&i| i != v).collect();
        let red: Vec<Vec<R>> = keep
            .iter()
            .map(|&a| keep.iter().map(|&b| m[a][b].sub_val(&m[a][v].mul_val(&pinv).mul_val(&m[v][b]))).collect())
            .collect();
        let jr: Vec<R> = keep.iter().map(|&a| j[a].sub_val(&m[a][v].mul_val(&pinv).mul_val(&j[v]))).collect();
        let n = keep.len();
        let mut mesh = Mesh::empty(n);
        let mut shunt = vec![R::zero(); n];
        for (a, (row, s)) in red.iter().zip(shunt.iter_mut()).enumerate() {
            for (b, x) in row.iter().enumerate() {
                *s = s.add_val(x);
                if a != b {
                    mesh.set_weight(a, b, x.neg_val());
                }
            }
        }
        Some((Self { mesh, shunt }, jr))
    }

    /// Kron reduction onto the first `keep` vertices with effective charges: what an observer
    /// who keeps only those levels sees. The field-sum pressure of the result equals the full
    /// one restricted to the kept vertices.
    pub fn kron_onto(&self, keep: usize, j: &[R]) -> Option<(Self, Vec<R>)> {
        let mut net = self.clone();
        let mut jj = j.to_vec();
        while net.len() > keep {
            let v = net.len() - 1;
            let (n2, j2) = net.eliminate(v, &jj)?;
            net = n2;
            jj = j2;
        }
        Some((net, jj))
    }
}

/// The aether of the generator `V_k`, cut at `levels` levels, with the forced shunt
/// `[k + 1] - (k + 1)` at every vertex.
///
/// With `tail = true` (only for `k = 1`) the levels beyond the cut are not dropped but
/// Kron-reduced: on the half-line the solution of `(L + m^2) g = 0` that decays as `q^{-n}`
/// sends flux `g_N - g_{N+1} = (1 - q^{-1}) g_N` across the cut, so the whole tail acts on the
/// last kept vertex as one extra shunt `hbar_q = 1 - q^{-1}`. Every cut then gives the same
/// vacuum Green function `g_n = q^{-n} / (q - 1)` (Lean `sl2_vacuum_green` on the half-line):
/// observers at every resolution agree. Without the tail the cut is a hard wall and they do
/// not. Over a finite ring "decays" is not a property; the tail is then the exact algebraic
/// boundary condition of the `q^{-1}` root. `None` when `q` is not a unit.
pub fn aether<R: RingScalar>(q: &R, k: usize, levels: usize, tail: bool) -> Option<ScreenedNetwork<R>> {
    let m2 = forced_shunt(q, k)?;
    let mut shunt = vec![m2; levels];
    if tail && k == 1 && levels > 0 {
        let hbar = R::one().sub_val(&q.try_inv()?);
        shunt[levels - 1] = shunt[levels - 1].add_val(&hbar);
    }
    Some(ScreenedNetwork { mesh: fusion_graph(k, levels), shunt })
}

/// The vacuum Green function `g_n = q^{-n} / (q - 1)` on `levels` levels. `None` when `q` or
/// `q - 1` is not a unit.
///
/// lean-ref: qou:QOU.FluidDynamics.AetherNetworkShunt.sl2_vacuum_green computes
pub fn vacuum_green<R: RingScalar>(q: &R, levels: usize) -> Option<Vec<R>> {
    let qi = q.try_inv()?;
    let c = q.sub_val(&R::one()).try_inv()?;
    let mut out = Vec::with_capacity(levels);
    let mut x = c;
    for _ in 0..levels {
        out.push(x.clone());
        x = x.mul_val(&qi);
    }
    Some(out)
}

/// `nu_q = hbar_q / 2 = (1 - q^{-1}) / 2`: the quantum-pressure coefficient in the chart where
/// one Reeb step has weight `hbar_q`, so that light crosses one edge per step (`c_q = 1`;
/// owner's card on PR #13091, 2026-12-07). `None` when `q` or `2` is not a unit.
pub fn nu_q<R: RingScalar>(q: &R) -> Option<R> {
    let hbar = R::one().sub_val(&q.try_inv()?);
    Some(hbar.mul_val(&R::from_i64(2).try_inv()?))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;
    use num_rational::BigRational;

    type F = ZMod<65537>;

    fn rat(n: i64, d: i64) -> BigRational {
        BigRational::new(n.into(), d.into())
    }

    #[test]
    fn sl2_shunt_is_q_inverse_times_square() {
        let q = F::new(5);
        let m2 = forced_shunt(&q, 1).unwrap();
        let qm1 = q.sub_val(&F::one());
        assert_eq!(m2, q.try_inv().unwrap().mul_val(&qm1.mul_val(&qm1)));
        // Classical limit: the shunt vanishes at q = 1 for every generator.
        for k in 0..6 {
            assert!(forced_shunt(&F::one(), k).unwrap().is_zero());
        }
    }

    #[test]
    fn empty_aether_sources_only_at_walls() {
        // Generator V_k: the quantum dimensions are source-free in the bulk; the walls n < k
        // carry -(k - n)[n + 1]. The cut at the top is a hard wall, so the top k levels carry
        // sources too; they are not looked at here.
        let q = F::new(3);
        for k in 1..5 {
            let levels = 12;
            let net = aether(&q, k, levels, false).unwrap();
            let d = quantum_dims(&q, levels).unwrap();
            let s = net.apply(&d);
            for n in 0..levels - k {
                let want = if n < k { F::from_i64(-((k - n) as i64)).mul_val(&d[n]) } else { F::zero() };
                assert_eq!(s[n], want, "k={k} n={n}");
            }
        }
    }

    #[test]
    fn empty_aether_pressure_is_minus_shunt() {
        // Off the walls the Madelung pressure of empty aether is -m^2 = (k + 1) - [k + 1].
        let q = rat(3, 2);
        let net = aether(&q, 1, 10, false).unwrap();
        let d = quantum_dims(&q, 10).unwrap();
        let m2 = forced_shunt(&q, 1).unwrap();
        for p in &net.pressure(&d)[1..9] {
            assert_eq!(p.clone().unwrap(), m2.neg_val());
        }
    }

    #[test]
    fn tail_makes_every_cut_agree() {
        // With the Kron-reduced tail, the vacuum Green function is the same at every cut.
        let q = rat(5, 4);
        for levels in 1..9 {
            let net = aether(&q, 1, levels, true).unwrap();
            let mut j = vec![rat(0, 1); levels];
            j[0] = rat(1, 1);
            let p = net.field_sum(&j).unwrap();
            assert_eq!(p, vacuum_green(&q, levels).unwrap(), "levels={levels}");
            assert_eq!(p[0], rat(4, 1)); // 1 / (q - 1)
        }
        // Without the tail the vacuum value moves with the cut.
        let hard = |l: usize| {
            let net = aether(&q, 1, l, false).unwrap();
            let mut j = vec![rat(0, 1); l];
            j[0] = rat(1, 1);
            net.field_sum(&j).unwrap()[0].clone()
        };
        assert_ne!(hard(3), hard(4));
    }

    #[test]
    fn field_sum_pressure_reads_the_configuration() {
        // Q_A(P) = J_A / P_A - m^2 at every unit site.
        let q = F::new(7);
        let net = aether(&q, 1, 16, true).unwrap();
        let mut j = vec![F::zero(); 16];
        j[3] = F::new(2);
        j[9] = F::from_i64(-1);
        let p = net.field_sum(&j).unwrap();
        assert_eq!(net.apply(&p), j);
        for (a, qa) in net.pressure(&p).into_iter().enumerate() {
            if let (Some(qa), Some(inv)) = (qa, p[a].try_inv()) {
                // The last vertex carries m^2 + hbar_q (the tail).
                assert_eq!(qa, j[a].mul_val(&inv).sub_val(&net.shunt[a]));
            }
        }
    }

    #[test]
    fn kron_observer_sees_the_same_pressure() {
        let q = rat(3, 2);
        let net = aether(&q, 2, 9, false).unwrap();
        let j: Vec<BigRational> = (0..9).map(|i| rat(if i % 3 == 0 { 1 } else { 0 }, 1)).collect();
        let full = net.field_sum(&j).unwrap();
        for keep in 1..9 {
            let (red, jr) = net.kron_onto(keep, &j).unwrap();
            assert_eq!(red.field_sum(&jr).unwrap(), full[..keep].to_vec(), "keep={keep}");
            assert!(red.mesh.is_symmetric());
        }
    }

    #[test]
    fn nu_q_is_half_hbar() {
        let q = F::new(9);
        let two = F::new(2);
        assert_eq!(two.mul_val(&nu_q(&q).unwrap()), F::one().sub_val(&q.try_inv().unwrap()));
        assert!(nu_q(&ZMod::<12>::new(5)).is_none()); // 2 is not a unit mod 12
    }
}
