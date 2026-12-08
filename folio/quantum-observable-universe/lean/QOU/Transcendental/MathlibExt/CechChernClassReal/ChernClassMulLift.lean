import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassMul

/-!
# `CechChernClassReal`, step 11 of 13: `chernClass_mul_lift`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_mul_lift
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech
variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}
variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- **Additivity for arbitrary lifts**: for any real lift `ζ` of `γγ'`, the class
`c₁(γγ')` differs from `c₁(γ) + c₁(γ')` by an integer coboundary. -/
theorem chernClass_mul_lift
    (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
    (ξ' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ' : IsRealLift γ' ξ')
    (ζ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hζ : IsRealLift (mulOneCocycle (contPresheaf_comm) γ γ') ζ) :
    ∃ t : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U,
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass _ ζ hζ).ev i j k a b c =
          (chernClass γ ξ hξ).ev i j k a b c * (chernClass γ' ξ' hξ').ev i j k a b c *
            (t.ev i j a b * t.ev j k b c * (t.ev i k a c)⁻¹) := by
  obtain ⟨t, ht⟩ := chernClass_lift_change (mulOneCocycle (contPresheaf_comm) γ γ') (ξ * ξ')
    (fun i j T a b => by
      simp only [PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ i j a b, hξ' i j a b]
      rfl) ζ hζ
  refine ⟨t, fun i j k T a b c => ?_⟩
  rw [ht, chernClass_mul]

end Cech
end CentralExtension
