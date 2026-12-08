import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassPull

/-!
# `CechChernClassReal`, step 10 of 13: `chernClass_mul`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_mul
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

/-- **Additivity of `c₁`** (written multiplicatively in `C(-, ℤ)`): for the
product lift, `c₁(γγ') = c₁(γ) + c₁(γ')` exactly at cochain level. -/
theorem chernClass_mul (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
    (ξ' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ' : IsRealLift γ' ξ') (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) :
    (chernClass (mulOneCocycle (contPresheaf_comm) γ γ') (ξ * ξ')
        (fun i j T a b => by
          simp only [PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ i j a b, hξ' i j a b]
          rfl)).ev i j k a b c =
      (chernClass γ ξ hξ).ev i j k a b c * (chernClass γ' ξ' hξ').ev i j k a b c :=
  (expExtension X).obstruction_mul γ ξ hξ contPresheaf_comm contPresheaf_comm γ' ξ' hξ'
    i j k a b c

end Cech
end CentralExtension
