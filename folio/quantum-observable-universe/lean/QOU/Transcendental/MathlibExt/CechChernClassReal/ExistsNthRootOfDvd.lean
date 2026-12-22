import QOU.Transcendental.MathlibExt.CechChernClassReal.KummerPiApply
import QOU.Transcendental.MathlibExt.CechChernClassReal

/-!
# `CechChernClassReal`, Kummer step 5 of 7: `exists_nthRoot_of_dvd`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which this chain follows. Names and namespaces are unchanged.

Archimedean step: T3 exists_nthRoot_of_dvd
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension

namespace Cech

variable (n : ℕ)

variable (X : Type) [TopologicalSpace X]

variable [NeZero n]

variable {X} {I : Type} {U : I → Opens X}
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- **`n`-th roots from divisibility.** If `c₁(γ)` is `n`-divisible modulo
integer coboundaries, `c₁ = δβ + n·θ`, then `γ` has an `n`-th root: a
`U(1)`-valued 1-**cocycle** `η` with `ηⁿ = γ`. -/
theorem exists_nthRoot_of_dvd
    (h : ∃ (β : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U)
      (θ : TwoCochain U (contPresheaf X (Multiplicative ℤ))),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ hξ).ev i j k a b c =
          β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹ * θ.ev i j k a b c ^ n) :
    ∃ η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U,
      ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        η.ev i j a b ^ n = γ.ev i j a b := by
  obtain ⟨β, θ, hβθ⟩ := h
  have := ((kummerExtension n X).exists_lift_iff γ (localRoot n ξ)
    (localRoot_lift n γ ξ hξ)).2
    ⟨mapOneCochain (postcomp X (kappa n) (continuous_kappa n)) β, fun i j k T a b c => by
      rw [kummer_obstruction n γ ξ hξ, hβθ, map_mul, map_pow, roots_pow_eq_one, mul_one]
      simp only [mapOneCochain, map_mul, map_inv]⟩
  obtain ⟨η, hη⟩ := this
  exact ⟨η, fun i j T a b => (kummer_π_apply n _ _).symm.trans (hη i j a b)⟩

end Cech

end CentralExtension
