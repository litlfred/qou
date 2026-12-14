import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormPrimeSymm

/-!
# `KZForm`, step 8 of 13: `hasFDerivAt_kzTerm`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T3 hasFDerivAt_kzTerm
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma hasFDerivAt_kzTerm (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) {y : Fin n → ℂ}
    (a b : Fin n) (hab : a ≠ b → y a ≠ y b) :
    HasFDerivAt (fun z : Fin n → ℂ => (κ * (z a - z b)⁻¹) • kzL ρ c a b)
      ((kzCoeff' κ y a b • pairDiff a b).smulRight (kzL ρ c a b)) y := by
  by_cases h : a = b
  · subst h
    have h0 : (kzCoeff' κ y a a • pairDiff a a).smulRight (kzL ρ c a a) = 0 := by
      ext δ u; simp
    have hf : (fun z : Fin n → ℂ => (κ * (z a - z a)⁻¹) • kzL ρ c a a) = fun _ => 0 :=
      funext fun z => ContinuousLinearMap.ext fun u => by simp
    rw [h0, hf]
    exact hasFDerivAt_const (𝕜 := ℝ) (0 : (Fin n → ℂ) →L[ℝ] A) y
  · have hy : y a - y b ≠ 0 := sub_ne_zero.2 (hab h)
    have hg : HasFDerivAt (fun z : Fin n → ℂ => z a - z b) (pairDiff a b) y :=
      (pairDiff a b).hasFDerivAt
    have hinv : HasFDerivAt (fun z : Fin n → ℂ => κ * (z a - z b)⁻¹)
        ((κ * -((y a - y b) ^ 2)⁻¹) • pairDiff a b) y :=
      HasDerivAt.comp_hasFDerivAt (f := fun z : Fin n → ℂ => z a - z b)
        (h₂ := fun w : ℂ => κ * w⁻¹) y ((hasDerivAt_inv hy).const_mul κ) hg
    have := hinv.smul_const (kzL ρ c a b)
    rwa [mul_neg] at this

end KZHolonomy
