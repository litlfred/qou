import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassLiftChange

/-!
# `CechChernClassReal`, step 9 of 13: `chernClass_pull`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_pull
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

/-- `c₁` is natural under refinement of the cover. -/
theorem chernClass_pull {J : Type} {V : J → Opens X} (r : J → I) (f : ∀ j, V j ⟶ U (r j)) :
    chernClass (pullOneCocycle U r f γ) (pullOneCochain U r f ξ)
        (fun j j' _ a b => hξ (r j) (r j') (a ≫ f j) (b ≫ f j')) =
      pullTwoCochain U r f (chernClass γ ξ hξ) :=
  (expExtension X).obstruction_pull γ ξ hξ r f

end Cech
end CentralExtension
