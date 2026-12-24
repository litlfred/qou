import QOU.Transcendental.Nuclear.MonodromyDatumRigidity
import QOU.Transcendental.QCalculus.CyclicDilogPentagon

/-!
# `MonodromyDatumRigidity`, step 2 of 2: `qpRatio_solution_independent`

Split from `QOU.Transcendental.Nuclear.MonodromyDatumRigidity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qpRatio_solution_independent
-/


namespace QOU.QBeta.MonodromyDatumRigidity

open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.CyclicDilogPentagon


/-- **The quasi-period readout is already solution-independent** (no pentagon
needed): for two `FaddeevPhi` solutions at `b`, wherever both are nonzero the
ratio `z ↦ Φ(z + ib)/Φ(z)` agrees, because `phi_b_quasiperiod` fixes it to the
common quasi-period factor `1 + q_b·e^{2πbz}`. This is the *local* half; the
pentagon input of `monodromy_datum_rigidity` is what extends invariance to the
*dual / large-argument* monodromy the local quasi-period does not pin. -/
theorem qpRatio_solution_independent {b : ℂ} {Φ₁ Φ₂ : ℂ → ℂ}
    [FaddeevPhi b Φ₁] [FaddeevPhi b Φ₂] (z : ℂ)
    (hz₁ : Φ₁ z ≠ 0) (hz₂ : Φ₂ z ≠ 0) :
    Φ₁ (z + I * b) / Φ₁ z = Φ₂ (z + I * b) / Φ₂ z := by
  have q1 := phi_b_quasiperiod (b := b) (Φ := Φ₁) z
  have q2 := phi_b_quasiperiod (b := b) (Φ := Φ₂) z
  -- Φᵢ z = P · Φᵢ (z+ib) with a common factor P; solve each for the ratio.
  set P : ℂ := 1 + Complex.exp (I * (Real.pi : ℂ) * (b : ℂ) ^ 2)
      * Complex.exp (2 * (Real.pi : ℂ) * b * z) with hP
  have hz1b : Φ₁ (z + I * b) ≠ 0 := fun h => hz₁ (by rw [q1, h, mul_zero])
  have hz2b : Φ₂ (z + I * b) ≠ 0 := fun h => hz₂ (by rw [q2, h, mul_zero])
  rw [q1, q2]
  rw [mul_comm P (Φ₁ (z + I * b)), mul_comm P (Φ₂ (z + I * b)),
    ← div_div, ← div_div, div_self hz1b, div_self hz2b]


end QOU.QBeta.MonodromyDatumRigidity
