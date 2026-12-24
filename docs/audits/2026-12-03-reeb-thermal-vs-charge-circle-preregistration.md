# Preregistration: Reeb as EM circle vs Reeb as time step (2026-12-03)

Written before any Lean was compiled.

## Setting (already on main)
`QOU/Core/ReebWeightGrading.lean` (owner choice 2026-12-03, "Hybrid: B built on the grading"):
a Z-grading A = ⊕ A_n gives one weight derivation ξ (n·a on A_n) and, for each unit u,
a Reeb step φ_u (uⁿ·a on A_n). The file says: "the choice of u is the one input the grading
does not supply."

## Hypothesis
The two readings are two choices of the same u, not two different generators:
- EM-circle reading: φ_u periodic (u of finite order). Charge = weight n.
- Time-step reading: u = q with q > 1 (a dilation, role 4 of `rem:reeb-u1-five-roles`). Charge = weight n.

## Claims to test in Lean (no empirical input, no q₀ value)
1. `step_comm`: φ_u and φ_v commute (so both readings can coexist on one algebra).
2. `zpow_eq_one_of_step_periodic`: if φ_u^Ω fixes a nonzero a ∈ A_n (A torsion-free over R),
   then (u^Ω)^n = 1. So periodicity on a charged element forces u to have finite order on that charge.
3. `step_not_periodic_of_one_lt`: over an ordered field, if 1 < u, n ≠ 0, Ω ≠ 0, then φ_u^Ω
   moves every nonzero a ∈ A_n. So the time-step reading is never periodic on a charged sector.

## Outcomes and what each means
- All three compile sorry-free: the readings are mutually exclusive choices of u on charged
  sectors, sharing ξ and the charge label n. "Orthogonal?" has no meaning in rank 1: there is one
  generator, and a Kaluza–Klein cross-term needs a second, independent grading (rank ≥ 2).
- Claim 3 fails: report the counterexample; the readings may coincide.
Physical words above are labelled readings only.
