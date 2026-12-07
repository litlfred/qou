//! Discrete step rules. Each step is a ring operation; there is no time variable.
//!
//! The paper defines the pieces used here (the Laplacian, the discrete quantum pressure, the
//! q-Reeb weight `1 - q^{-1}` and the dressed transport `v + (1 - q^{-1}) w`), but it does not
//! define a time step on a graph. Every rule in this module is therefore a **Reading**: a
//! composition of defined pieces, for the simulators only. Which rule drives the simulators is
//! the owner's choice (issue #11103); [`StepRule`] lets a caller switch.

use gs_basis::scalar::RingScalar;
use serde::{Deserialize, Serialize};

use crate::aether::{nu_q, ScreenedNetwork};
use crate::mesh::Mesh;

/// The q-Reeb weight `hbar_q = 1 - q^{-1}`, for `q` a unit. `None` when `q` is not a unit.
///
/// lean-ref: qou:QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge.qReebWeight computes
pub fn q_reeb_weight<R: RingScalar>(q: &R) -> Option<R> {
    Some(R::one().sub_val(&q.try_inv()?))
}

/// The dressed transport `v + (1 - q^{-1}) w`, componentwise. `None` when `q` is not a unit.
///
/// lean-ref: qou:QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge.qReebDressing computes
pub fn q_reeb_dressing<R: RingScalar>(q: &R, v: &[R], w: &[R]) -> Option<Vec<R>> {
    let h = q_reeb_weight(q)?;
    Some(v.iter().zip(w).map(|(x, y)| x.add_val(&h.mul_val(y))).collect())
}

/// Which ring operation advances the mesh by one step.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub enum StepRule {
    /// **Reading.** `a -> a + hbar_q (Delta a)`: the dressed transport with the Laplacian as
    /// the vertical part. At a site where `a_A` is a unit this is
    /// `a_A (1 - hbar_q Q_A(a))`, so the discrete quantum pressure is the per-site factor.
    Pressure,
    /// **Reading.** `a_A -> sum_B kappa_AB a_B`: each site re-emits to its neighbours
    /// (Huygens on a graph). Its stationary directions are the eigenvectors the tower
    /// pressure proposition uses (quantum dimensions, Markov weights).
    Reemission,
    /// **Reading.** `a -> a + nu_q (J - (L + m^2) a)` with `nu_q = hbar_q / 2`, on a screened
    /// network carrying the particle sources `J` (see [`step_screened`]). Its fixed point is the
    /// field-sum pressure `P = G J` of the configuration, so the pressure is computed from the
    /// configuration and the coefficient only sets how fast the state relaxes to it. At a unit
    /// site the factor is `1 - nu_q (Q_A(a) - Q_A(P))`: the state moves by its pressure in
    /// excess of the configuration's own. `nu_q = hbar_q / 2` is the chart with `c_q = 1`
    /// (owner's card on PR #13091). Through [`step`] (no shunt, no sources) it is
    /// `a + nu_q Delta a`. `None` when `q` or `2` is not a unit.
    FieldSum,
}

/// One step of `rule` on amplitude `a`. `None` only when the rule needs `q` to be a unit and
/// it is not.
pub fn step<R: RingScalar>(mesh: &Mesh<R>, rule: StepRule, q: &R, a: &[R]) -> Option<Vec<R>> {
    match rule {
        StepRule::Pressure => q_reeb_dressing(q, a, &mesh.laplacian(a)),
        StepRule::FieldSum => {
            let nu = nu_q(q)?;
            Some(a.iter().zip(mesh.laplacian(a)).map(|(x, l)| x.add_val(&nu.mul_val(&l))).collect())
        }
        StepRule::Reemission => Some(
            (0..mesh.len())
                .map(|i| {
                    (0..mesh.len())
                        .fold(R::zero(), |acc, j| acc.add_val(&mesh.weight(i, j).mul_val(&a[j])))
                })
                .collect(),
        ),
    }
}

/// One step of `rule` on a screened network with particle sources `j`. [`StepRule::FieldSum`]
/// uses the shunt and the sources; the other rules use the conductances only, as [`step`].
pub fn step_screened<R: RingScalar>(
    net: &ScreenedNetwork<R>,
    j: &[R],
    rule: StepRule,
    q: &R,
    a: &[R],
) -> Option<Vec<R>> {
    match rule {
        StepRule::FieldSum => {
            let nu = nu_q(q)?;
            let la = net.apply(a);
            Some(a.iter().zip(j).zip(la).map(|((x, s), l)| x.add_val(&nu.mul_val(&s.sub_val(&l)))).collect())
        }
        _ => step(&net.mesh, rule, q, a),
    }
}

/// `count` steps from `a`, returning every state including the start.
pub fn orbit<R: RingScalar>(
    mesh: &Mesh<R>,
    rule: StepRule,
    q: &R,
    a: &[R],
    count: usize,
) -> Option<Vec<Vec<R>>> {
    let mut out = vec![a.to_vec()];
    for _ in 0..count {
        let next = step(mesh, rule, q, out.last().unwrap())?;
        out.push(next);
    }
    Some(out)
}

/// The first `t > 0` with `orbit[t] == orbit[s]` for some `s < t`, as `(s, t - s)`: the
/// pre-period and the period. Over a finite ring every orbit is eventually periodic, because
/// there are finitely many states. Gives up after `limit` steps.
pub fn find_cycle<R: RingScalar + std::hash::Hash>(
    mesh: &Mesh<R>,
    rule: StepRule,
    q: &R,
    a: &[R],
    limit: usize,
) -> Option<(usize, usize)> {
    let mut seen = std::collections::HashMap::new();
    let mut cur = a.to_vec();
    for t in 0..=limit {
        if let Some(&s) = seen.get(&cur) {
            return Some((s, t - s));
        }
        seen.insert(cur.clone(), t);
        cur = step(mesh, rule, q, &cur)?;
    }
    None
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    type F = ZMod<101>;

    fn cycle(n: usize) -> Mesh<F> {
        let mut m = Mesh::empty(n);
        for i in 0..n {
            m.set_edge(i, (i + 1) % n, F::one());
        }
        m
    }

    #[test]
    fn pressure_step_is_pressure_factor_at_units() {
        let m = cycle(6);
        let q = F::new(3);
        let a: Vec<F> = [1, 5, 2, 8, 3, 9].iter().map(|&x| F::new(x)).collect();
        let next = step(&m, StepRule::Pressure, &q, &a).unwrap();
        let h = q_reeb_weight(&q).unwrap();
        for (i, p) in m.pressure(&a).into_iter().enumerate() {
            let p = p.unwrap();
            let factor = F::one().sub_val(&h.mul_val(&p));
            assert_eq!(next[i], a[i].mul_val(&factor));
        }
    }

    #[test]
    fn classical_q_is_frozen() {
        // q = 1 gives hbar_q = 0, so the pressure step is the identity.
        let m = cycle(5);
        let a: Vec<F> = [4, 1, 7, 2, 6].iter().map(|&x| F::new(x)).collect();
        assert_eq!(step(&m, StepRule::Pressure, &F::one(), &a).unwrap(), a);
    }

    #[test]
    fn finite_ring_orbits_cycle() {
        let m = cycle(4);
        let a: Vec<F> = [1, 0, 0, 0].iter().map(|&x| F::new(x)).collect();
        assert!(find_cycle(&m, StepRule::Pressure, &F::new(3), &a, 200_000).is_some());
    }

    #[test]
    fn non_unit_q_has_no_step() {
        type R = ZMod<12>;
        let mut m: Mesh<R> = Mesh::empty(2);
        m.set_edge(0, 1, R::one());
        assert!(step(&m, StepRule::Pressure, &R::new(4), &[R::one(), R::zero()]).is_none());
    }

    #[test]
    fn field_sum_step_fixes_the_configuration_pressure() {
        let q = F::new(3);
        let net = crate::aether::aether(&q, 1, 8, true).unwrap();
        let mut j = vec![F::zero(); 8];
        j[2] = F::one();
        let p = net.field_sum(&j).unwrap();
        assert_eq!(step_screened(&net, &j, StepRule::FieldSum, &q, &p).unwrap(), p);
        // Any other state moves.
        let a = vec![F::one(); 8];
        assert_ne!(step_screened(&net, &j, StepRule::FieldSum, &q, &a).unwrap(), a);
    }
}
