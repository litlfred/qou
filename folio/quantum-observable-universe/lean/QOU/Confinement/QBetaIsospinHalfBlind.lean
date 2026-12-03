import QOU.Confinement.QBetaChiralityReduction

/-!
# The isospin-½ block does not see `Δ_S`

Label C of the Q_β flavour question reads n ↔ p as the T³ flip inside isospin ½, which is the
`(2,1)` block of `H₃(q)`. `QBetaChiralityReduction.chi21_deltaS` proves that the `(2,1)` character
of `Δ_S` vanishes. This file records the consequence for traces: a block-weighted trace supported
on the isospin-½ block (`y₃ = y₁₁₁ = 0`) gives `τ(Δ_S) = 0`, whatever its `(2,1)` weight. So
label C with the current `Δ_S` gives `Q_β = 0`; a label-C derivation needs a decay element with
non-zero `(2,1)` character.

More generally, two block-weighted traces with the same `y₃ − y₁₁₁` agree on `Δ_S`: the
`(2,1)` weight never enters.
-/

namespace QOU.QuarkState.QBetaIsospinHalfBlind

open QOU.QuarkState.QBetaChiralityReduction QOU.QuarkState.RightLineTraceObstruction

variable {K : Type*} [Field K] {q : K}

/-- A trace supported on the isospin-½ block gives zero on `Δ_S`. -/
theorem tau_deltaS_isospinHalf (h2 : (2 : K) ≠ 0) (hq : q ≠ 0) (y21 : K) :
    tau 0 y21 0 (deltaS q) = 0 := by
  rw [tau_deltaS h2 hq]; ring

/-- The `(2,1)` weight never enters `τ(Δ_S)`. -/
theorem tau_deltaS_indep_y21 (h2 : (2 : K) ≠ 0) (hq : q ≠ 0) (y3 y21 y21' y111 : K) :
    tau y3 y21 y111 (deltaS q) = tau y3 y21' y111 (deltaS q) := by
  rw [tau_deltaS h2 hq, tau_deltaS h2 hq]

end QOU.QuarkState.QBetaIsospinHalfBlind
