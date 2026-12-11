---
# qou-wsnq
$schema: bean/1.0.0
title: Formalize relational quantum pressure gradient 1-cochain and reduced Burau chiral q-spiroid dichotomy
status: completed
type: task
priority: normal
tags:
    - quantum-pressure
    - lean
    - fluid-dynamics
created_at: 2026-12-08T14:04:35Z
updated_at: 2026-12-08T19:21:25Z
parent: qou-o9iw
---

Claimed by `claude/quantum-pressure-gradient-and-burau-spiroid-20261208` (Gist §2.2). Formalize over `[CommRing K]` in `QOU/FluidDynamics/RelationalQuantumPressureGradient.lean` (`0 sorry`, `outside boundary: 0`): (1) multiplicative state-weight ratio 1-cocycle `rho_AB = a_B * Ring.inverse a_A` (scale invariance, triangle cocycle, Cartesian product decoupling); (2) discrete quantum pressure gradient 1-cochain `qpGrad kappa a A B = qp kappa a B - qp kappa a A` (exact coboundary / zero circulation along closed walks, stationary Bohm force balance `-qpGrad = U_B - U_A` eliminating global eigenvalue `E`, box-product subsystem decoupling without `R^{3N}`, symmetric-network Wronskian reciprocity `sum_A a_A b_A (Q_A(b) - Q_A(a)) = 0` & zero monopole `sum_A a_A Q_A(a) = 0`, and Kron star-mesh invariance); (3) reduced Burau chiral transfer matrix `V(q) = beta(sigma_1) beta(sigma_2)^{-1} = [[1-q, -q^{-1}], [1, -q^{-1}]]` (`det = 1`, `tr V(q) = 1 - [2]_q = Q_0`, `tr V(q) - tr V(1) = 2 - [2]_q = -q hbar_q^2 = Q_bulk`, and sign dichotomy between elliptic `q`-spiroid bounded rotation at `t = +q_0` (`Delta(q_0) < 0`) vs hyperbolic Arnold cat-map saddle at `t = -q_0` (`V(-1) = [[2,1],[1,1]]`, `Delta(-q_0) > 0`)). Add 85-dps probe/witness and One-Voice Folio blocks in `fluid-dynamics/` (disjoint from sibling PR #13054 in `information-theory/`).


- **2026-12-08T19:21Z (`merge-steward`):** Completed and landed on `origin/main` via **`PR #13256`** (`539ab59e743d` -> **`abf61fe760b27b17698495da14f90c36c6346823`**).
