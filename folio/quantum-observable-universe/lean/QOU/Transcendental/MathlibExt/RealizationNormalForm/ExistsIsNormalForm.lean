import QOU.Transcendental.MathlibExt.RealizationNormalForm.FaceUnique

/-!
# RealizationNormalForm: `exists_isNormalForm`

* `IsNormalForm`: `(y, s)` is the normal form of `(x, t)`.
* `exists_isNormalForm`

Archimedean step: T3 `exists_isNormalForm`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- `(y, s)` is the normal form of `(x, t)`. -/
def IsNormalForm (x : K _⦋n⦌) (t : simplex.{u} n) (y : K _⦋m⦌) (s : simplex.{u} m) : Prop :=
  y ∈ K.nonDegenerate m ∧ ∃ (l : ℕ) (θ : ⦋l⦌ ⟶ ⦋n⦌) (r : simplex.{u} l) (σ : ⦋l⦌ ⟶ ⦋m⦌),
    Function.Injective θ.toOrderHom ∧ Interior r ∧ push θ r = t ∧ Epi σ ∧
      K.map θ.op x = K.map σ.op y ∧ push σ r = s

theorem exists_isNormalForm (x : K _⦋n⦌) (t : simplex.{u} n) :
    ∃ (m : ℕ) (y : K _⦋m⦌) (s : simplex.{u} m), IsNormalForm x t y s := by
  obtain ⟨l, θ, r, h1, h2, h3⟩ := exists_face t
  obtain ⟨m, σ, hσ, y, hy⟩ := K.exists_nonDegenerate (K.map θ.op x)
  exact ⟨m, y, push σ r, y.2, l, θ, r, σ, h1, h2, h3, hσ, hy, rfl⟩

end SSet
