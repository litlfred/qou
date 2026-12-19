import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.DNZInv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BlochWignerFiveTermInstance`, step 9 of 24: `hasFDerivAt_comp_of_hasDerivAt`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_comp_of_hasDerivAt
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- **The Bloch–Wigner function on all of `ℂ`.**  The Neumann–Zagier formula off
the cut `(1, ∞)`, and `−D(1/z)` on it. -/
noncomputable def blochD (z : ℂ) : ℝ :=
  if z.im = 0 ∧ 1 < z.re then -DNZ z⁻¹ else DNZ z

/-- Chain rule against a holomorphic map, for anything with derivative `DLin`. -/
theorem hasFDerivAt_comp_of_hasDerivAt {F : ℂ → ℝ} {g : ℂ → ℂ} {d z : ℂ}
    (hF : HasFDerivAt F (DLin (g z)) (g z)) (hg : HasDerivAt g d z) :
    HasFDerivAt (fun w => F (g w))
      (Complex.imCLM.comp ((ContinuousLinearMap.mul ℝ ℂ) (cD (g z) * d))) z := by
  have h := hF.comp z (hg.hasFDerivAt.restrictScalars ℝ)
  refine h.congr_fderiv ?_
  ext v
  simp [DLin_apply, mul_assoc, mul_comm d v]

end QOU.Archimedean.FiveTermProof
