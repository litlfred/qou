import QOU.Transcendental.MassTheory.MTower.MassiveKenyonChainReal.MassSqSinh

/-!
# The colour ladder as a massive Kenyon chain — evaluation layer (`ℝ`): the archimedean step

The algebraic part of this module lives in `QOU.Core.MassiveKenyonChainReal` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `mass_sq_sinh` (kept with it, because their statements or proofs are analytic or use it: `qIntBal_sinh`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `MassiveKenyonChainReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 qIntBal_sinh
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

/-- `[n] = sinh(nλ)/sinh λ` at `q = e^λ`. -/
theorem qIntBal_sinh (l : ℝ) (n : ℕ) :
    qIntBal (Real.exp l) n = Real.sinh (n * l) / Real.sinh l := by
  have h1 : Real.exp l ^ n = Real.exp (n * l) := (Real.exp_nat_mul l n).symm
  have h2 : (Real.exp l)⁻¹ ^ n = Real.exp (-(n * l)) := by
    rw [← Real.exp_neg, ← Real.exp_nat_mul]; ring_nf
  unfold qIntBal
  rw [h1, h2, ← Real.exp_neg l, Real.sinh_eq, Real.sinh_eq,
    div_div_div_cancel_right₀ (two_ne_zero : (2 : ℝ) ≠ 0)]

end QOU.MassTheory.MTower.MassiveKenyonChain
