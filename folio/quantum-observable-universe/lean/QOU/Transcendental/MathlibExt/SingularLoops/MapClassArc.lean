import QOU.Transcendental.MathlibExt.SingularLoops.ArcTrans

/-!
# SingularLoops: `mapClass_arc`

* `mapClass_arc`

Archimedean step: T3 `mapClass_arc`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem mapClass_arc (γ : Path z z) : ∃ h h', mapClass (ofSing (arc γ).1).hom
    (segPoint 0) (segPoint 1) = eqToHom h ≫ pathClass γ ≫ eqToHom h' := by
  let δ : Path (segPoint.{u} 0) (segPoint 1) := ⟨⟨segPoint, continuous_segPoint⟩, rfl, rfl⟩
  have h₁ : (ofSing (arc γ).1).hom (segPoint 0) = z := γ.source
  have h₂ : (ofSing (arc γ).1).hom (segPoint 1) = z := γ.target
  have := pathClass_congr (γ := δ.map (ofSing (arc γ).1).hom.continuous) (γ' := γ) (fun _ => rfl)
    h₁ h₂
  exact ⟨_, _, (mapClass_eq (ofSing (arc γ).1).hom δ).symm.trans this⟩

end TopCat
