import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.SmulRightSmulEq

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `KZForm`, step 10 of 13: `continuousOn_kzTerm`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 continuousOn_kzTerm
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

set_option synthInstance.maxHeartbeats 100000 in
lemma continuousOn_kzTerm (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (a b : Fin n) :
    ContinuousOn
      (fun z : Fin n → ℂ => (kzCoeff' κ z a b • pairDiff a b).smulRight (kzL ρ c a b))
      (confSet n) := by
  haveI : ContinuousAdd ((Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A) :=
    (SeminormedAddCommGroup.toIsTopologicalAddGroup
      (E := (Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A)).toContinuousAdd
  have hg : ContinuousOn (fun z : Fin n → ℂ => kzCoeff' κ z a b) (confSet n) := by
    by_cases h : a = b
    · subst h
      simpa [kzCoeff'] using
        (continuousOn_const : ContinuousOn (fun _ : Fin n → ℂ => (0 : ℂ)) _)
    · refine (continuousOn_const.mul (ContinuousOn.inv₀ ?_ ?_)).neg
      · exact (((continuous_apply a).sub (continuous_apply b)).pow 2).continuousOn
      · intro z hz
        exact pow_ne_zero 2 (sub_ne_zero.2 fun he => h (hz he))
  have hfun :
      (fun z : Fin n → ℂ => (kzCoeff' κ z a b • pairDiff a b).smulRight (kzL ρ c a b)) =
      fun z => (kzCoeff' κ z a b).re • (pairDiff a b).smulRight (kzL ρ c a b) +
        (kzCoeff' κ z a b).im • (Complex.I • pairDiff a b).smulRight (kzL ρ c a b) :=
    funext fun z => smulRight_smul_eq _ _ _
  rw [hfun]
  have hc1 : ContinuousOn (fun _ : Fin n → ℂ => (pairDiff a b).smulRight (kzL ρ c a b))
      (confSet n) := continuousOn_const
  have hc2 : ContinuousOn
      (fun _ : Fin n → ℂ => (Complex.I • pairDiff a b).smulRight (kzL ρ c a b))
      (confSet n) := continuousOn_const
  exact ((Complex.continuous_re.comp_continuousOn hg).smul hc1).add
    ((Complex.continuous_im.comp_continuousOn hg).smul hc2)

end KZHolonomy
