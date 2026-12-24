import QOU.Transcendental.MathlibExt.CechChernClassH2.ChernH2Conj
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 7 of 11: `exists_nthRoot_iff_cocycle`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_nthRoot_iff_cocycle
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

variable (n : ℕ) [NeZero n]

/-- **Kummer criterion, cocycle form.** `γ` has an `n`-th root iff
`c₁ = δβ · θⁿ` with `θ` an integer 2-**cocycle**: the class `[c₁]` is `n` times
a class on the cover. -/
theorem exists_nthRoot_iff_cocycle :
    (∃ η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U,
      ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        η.ev i j a b ^ n = γ.ev i j a b) ↔
    ∃ (β : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U)
      (θ : TwoCocycle U (contPresheaf X (Multiplicative ℤ))),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ hξ).ev i j k a b c =
          β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹ * θ.ev i j k a b c ^ n := by
  rw [exists_nthRoot_iff n γ ξ hξ]
  constructor
  · rintro ⟨β, θ, hθ⟩
    refine ⟨β, { toTwoCochain := θ, cocycle := ?_ }, hθ⟩
    intro i j k l T a b c d
    letI : CommGroup ((contPresheaf X (Multiplicative ℤ)).obj (op T)) :=
      { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
    apply contInt_pow_injective (NeZero.ne n)
    exact core_pow_cocycle n _ _ _ _ _ _ _ _ _ _ _ _
      (hθ i j k a b c) (hθ i k l a c d) (hθ j k l b c d) (hθ i j l a b d)
      (chernClass_cocycle γ ξ hξ i j k l a b c d)
      (core_coboundary_cocycle _ _ _ _ _ _)
  · rintro ⟨β, θ, hθ⟩
    exact ⟨β, θ.toTwoCochain, hθ⟩

end Cech

end CentralExtension
