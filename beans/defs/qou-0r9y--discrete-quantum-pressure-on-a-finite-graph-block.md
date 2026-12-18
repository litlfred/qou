---
# qou-0r9y
$schema: bean/1.0.0
title: 'Discrete quantum pressure on a finite graph: block + sorry-free Lean'
status: completed
type: task
priority: normal
created_at: 2026-12-03T13:01:56Z
updated_at: 2026-12-15T12:01:25Z
parent: qou-lcdm
---

Q_A(a) = -(Delta a)_A/a_A over a field. Prove: scale invariance; additivity on Cartesian product graphs; Fisher identity sum a^2 Q = Dirichlet energy (>=0, =0 iff constant per component); Bohm balance Q = E - V for stationary a; quantum force (nabla Q). Place next to fluid-dynamics/madelung-fluid and DECNavierStokes.lean. Gist's Phi_B-Phi_A is the osmotic velocity, not the pressure. Awaiting owner PR approval (card 2026-12-03).
Report: /mnt/project-files/quantum-pressure/2026-12-03-gist-review.md


2026-12-03 13:05Z: volume-free categorical form. On the fusion graph of -⊗X with a_A = quantum dim d_A: Q_A = deg(A) - d_X exactly (multiplicativity). U_q(sl2): bulk Q = 2-[2]_q = -(q^{1/2}-q^{-1/2})^2 (= -0.010897 at q0), boundary Q_0 = 1-[2]_q; gradient zero in bulk. Fisher identity needs a finite graph (sum d^2 = global dimension). Owner asked for volume-free statement. Next: Hecke/Young lattice with convention-D Markov weights.


## 2026-12-15 — completed (milestone drain round 2, physics-scope batch, on main 129211883)
Done on main: block prop:discrete-quantum-pressure (fluid-dynamics/discrete-quantum-pressure) with its Madelung-factor remark, Lean QOU/FluidDynamics/DiscreteQuantumPressure.lean: scale invariance (qp_smul), Fisher identity (two_mul_sum_sq_qp), Bohm balance for stationary a (qp_eq_of_stationary), Cartesian products (qp_boxProd), force (qp_force_eq_deg_sub), fusion graph (qp_fusion), main theorem discrete_quantum_pressure.
