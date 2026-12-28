# The quantum pressure between linked components at each Wick step

2026-12-28. Owner (litlfred), 03:55Z: *"also need to update q-ILP so that during each wick step of reeb circuit, quantum
pressure between linked components knots may needs to be recalculated"*, and 03:56Z: *"(recursive step/rule for working on
the filtration, going both up or down confinement levels / q^k powers)"*. The subdivision and simultaneous-fold drawing in
the same message belong to the simulator thread, not here.

Lean: [`QOU/FluidDynamics/WickStepPressure.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/WickStepPressure.lean),
sorry-free, lean-direct exit 0 with `-DautoImplicit=false`, `#print axioms` gives only `propext`, `Classical.choice`,
`Quot.sound`. No measured value is used. No paper block changes.

Status words: **Lean** = proved there; **chosen** = put in; **measured** = counted in the tree on 2026-12-28.

## 1. Literature

- Bohm's quantum potential depends on the current density, so time-dependent Bohmian dynamics recomputes it at every
  time step: the quantum trajectory method, Lopreore and Wyatt, PRL 82 (1999) 5190; Wyatt, *Quantum Dynamics with
  Trajectories* (Springer 2005), ch. 4. The pressure is a functional of the state, not a fixed potential.
- In imaginary (Wick) time the same object is Nelson's osmotic term (Nelson, Phys. Rev. 150 (1966) 1079), and the
  imaginary-time step is the modular (KMS) flow (Takesaki, *Tomita's theory of modular Hilbert algebras*, LNM 128, 1970).
  In the corpus that step is `def:reeb-thermal-circle`, `σ_q = φ_{q⁻²}` (`QOU.Core.ReebStepReadings.thermalStep`).
- `q^k + q^{−k}` obeys the Chebyshev three-term recurrence (Mason and Handscomb, *Chebyshev Polynomials*, CRC 2003, §1.2).

## 2. How pressure enters the q-ILP today (measured)

- `def:fixed-strand-q-ilp` (`FixedStrandQILP.cost`) orders states by crossings, then active pairs, then the action `S`.
  No pressure term appears in it.
- `ConfinementILPPartition.partitionFn` weights states by `q^{−cost}` with an integer cost. No pressure term.
- No production producer has a quantum-pressure term (stability audit, PR 11303).

So the pressure does not enter once or per step: it does not enter. The change below is the first place it could.

## 3. What is proved

| Statement | Status |
|---|---|
| A Wick step multiplies the edge ratio `a_B/a_A` by `u^{n_B−n_A}` (`u = q⁻²`, `n` the Reeb weight) | Lean, `ratio_step` |
| The edge term `κ(r−1)` of the discrete pressure obeys `e_{k+1} = v e_k + κ(v−1)`, `v = u^d`, and runs back down with `v⁻¹` | Lean, `edge_succ`, `edge_pred` |
| One step changes the edge by `(v−1) κ r_k` | Lean, `edge_succ_sub` |
| Components of equal Reeb weight: the edge never changes, no recomputation | Lean, `edge_const_of_equal_weight` |
| A nonzero edge is unchanged by a step exactly when `v = 1` | Lean, `edge_step_eq_iff` |
| Thermal step, `1 < q`, weight difference `d ≠ 0`: `v ≠ 1`, so the edge changes at every step | Lean, `thermal_factor_ne_one` |
| Level pressure `P_k = q^k + q^{−k} − 2`: `(P_{k+2}+2) = (P_1+2)(P_{k+1}+2) − (P_k+2)`, solvable up or down | Lean, `levelP_succ_succ`, `levelP_pred` |
| `P_{2k} = P_k(P_k+4)` (the `k = 1` case is `ReebPressureIterated.pressure_sq`); `q^k P_k = (q^k−1)²` | Lean, `levelP_double`, `levelP_mul_pow` |
| Recomputing the action at each step never reorders states that differ in crossings or in active pairs | Lean, `cost_lt_of_crossings_lt`, `cost_lt_of_active_lt` |
| If two steps order `s`, `t` differently, then `s` and `t` tie on crossings and active pairs | Lean, `tie_of_order_change` |
| The pressure enters the q-ILP through the action `S` | chosen |
| Which Reeb weight a linked component carries; `κ` supported on linked pairs | chosen (theorems hold for any) |

## 4. Answer

1. **"May need to be recalculated" has an exact form.** Between two linked components the pressure must be recomputed at
   a Wick step exactly when their Reeb weights differ. Equal weights (for example two charge-neutral components under the
   thermal grading) keep the same pressure for the whole circuit. This is derived, not chosen.
2. **The recompute is one multiplication per edge**, `e ↦ v e + κ(v−1)`, and it runs backwards with `v⁻¹`. The level
   pressures on the `q`-power filtration obey a three-term rule that steps one level up or down, and a doubling rule that
   jumps from level `k` to `2k`. This is the recursive rule asked for at 03:56Z.
3. **Effect on the q-ILP is limited to ties.** Because the pressure sits in the third cost component, recomputing it per
   step can only reorder states that already tie on crossings and active pairs. The ground-state crossing number and
   active-pair number are the same at every step.

## 5. What changes numerically

Nothing scored moves. No producer carries a pressure term, and the q-ILP has no solver that evaluates `S` yet (the Lean
q-ILP only counts). So no probe was run and none was preregistered. A probe becomes meaningful once a solver enumerates
the tie classes of a scored process: then it should count, per Wick step, how many tie classes change their pick.

## 6. Open

- Which grading gives a linked component its Reeb weight (half the torus-weight sum, per `def:reeb-thermal-circle`) and
  whether the components of a nucleon differ in it. If they do not, the per-step recomputation is empty for the nucleon.
- Putting the pressure into the first cost component instead would change ground states; that is a different choice,
  for the owner.

## 7. The inward "lightning" walk as a q-ILP solver (owner, 04:19Z)

Owner: *"model it like lightning = reeb circuit ... moving both up and down ... two divisions / two wick steps ...
recursive rule moving always towards center trying to get the Pentagon midpoint on the kth step ... each step is like
doing a correction to get to minimized action = qilps solution = tetrahedral folding. two braid words sets the gradient
conditions of the qILP. does that work?"*

Literature. Lightning as harmonic-potential growth is the dielectric breakdown model (Niemeyer, Pietronero, Wiesmann,
PRL 52 (1984) 1033). It is stochastic and grows fractal branches, so it does not minimise anything; its deterministic
limit is greedy steepest descent. Ring-by-ring elimination toward the centre and back is nested dissection / Kron
reduction (George, SIAM J. Numer. Anal. 10 (1973) 345; Dörfler and Bullo, IEEE TCAS-I 60 (2013) 150), and the down-up
pass is a multigrid V-cycle (Briggs, Henson, McCormick, *A Multigrid Tutorial*, SIAM 2000). For integer problems, local
steepest descent reaches the global optimum exactly when the cost is discrete-convex (L♮-convex; Murota, *Discrete
Convex Analysis*, SIAM 2003, ch. 7 and 10).

| Part of the proposal | Verdict |
|---|---|
| Down k steps to the midpoint, then up k steps, for the quadratic action with the two words as boundary data | **works, exact** (probe `wick_ring_relaxation`, R1), if each down step is a Kron elimination, not a local average |
| Each local step lowers the action | **works**, monotone, but local averaging reaches the minimum only in the limit (R2, R3) |
| The walk's end point is the q-ILP solution | **not shown**. The q-ILP is integer and lexicographic (crossings first). Its feasible set is not convex in the power: `V^{3m}` is confined for `m ≤ 20` at `q₀`, then not, then again with period `4L` (`BaryonPressureLadder`, audit 2026-12-15 §3). A local descent can stop at a non-optimal integer point. |
| q-ILP solution = tetrahedral folding | **not shown**; open in issue #20592 ("least action in a stated class") |
| Two braid words as "gradient conditions" | **a choice**: values on the boundary (Dirichlet) give a unique answer; gradients (Neumann) give one only up to a constant and need the two words' fluxes to balance |

What would make it work for the integer problem: prove the q-ILP cost is L♮-convex in the move variables of the walk
(then the walk is exact), or use the walk only as the relaxation that orders the search, with the integer pick made by
the q-ILP rule as now.
