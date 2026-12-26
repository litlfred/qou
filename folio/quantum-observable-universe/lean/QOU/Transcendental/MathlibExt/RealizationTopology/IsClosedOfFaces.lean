import QOU.Transcendental.MathlibExt.RealizationNormalForm
import QOU.Transcendental.MathlibExt.SubdivisionMesh

/-!
# RealizationTopology: `isClosed_of_faces`

* `isClosed_of_faces`: the preimage in a simplex of a set of points, as a finite union over the
  faces.

Archimedean step: T3 `isClosed_of_faces`
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

instance : T2Space (simplex.{u} n) := by
  have : T2Space (⦋n⦌ : SimplexCategory).toTopObj :=
    inferInstanceAs (T2Space (Subtype _))
  exact (simplexHomeo n).symm.t2Space

/-- The preimage in a simplex of a set of points, as a finite union over the faces. -/
theorem isClosed_of_faces (x : K _⦋n⦌) (S : Set (toTop.obj K))
    (h : ∀ (l : ℕ) (θ : ⦋l⦌ ⟶ ⦋n⦌), ∃ E : Set (simplex.{u} l), IsClosed E ∧
      (∀ r ∈ E, pointOf (K.map θ.op x) r ∈ S) ∧
      ∀ r, Interior r → pointOf (K.map θ.op x) r ∈ S → r ∈ E) :
    IsClosed (pointOf x ⁻¹' S) := by
  choose E hE h1 h2 using h
  have : pointOf x ⁻¹' S = ⋃ l : Fin (n + 1), ⋃ θ : (⦋l.1⦌ ⟶ ⦋n⦌), push θ '' E l θ := by
    ext t
    simp only [Set.mem_preimage, Set.mem_iUnion]
    constructor
    · intro ht
      obtain ⟨l, θ, r, hθ, hr, rfl⟩ := exists_face t
      have : Mono θ := SimplexCategory.mono_iff_injective.mpr hθ
      refine ⟨⟨l, Nat.lt_succ_of_le (SimplexCategory.le_of_mono θ)⟩, θ, r, ?_, rfl⟩
      exact h2 l θ r hr ((pointOf_map θ x r).symm ▸ ht)
    · rintro ⟨l, θ, r, hr, rfl⟩
      exact pointOf_map θ x r ▸ h1 _ θ r hr
  rw [this]
  have fin (l : ℕ) : Finite (⦋l⦌ ⟶ ⦋n⦌) := by
    refine Finite.of_injective (fun θ => (θ.toOrderHom : Fin (l + 1) → Fin (n + 1))) ?_
    intro a b h
    exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ h)
  refine isClosed_iUnion_of_finite fun l => ?_
  have := fin l
  refine isClosed_iUnion_of_finite fun θ => ?_
  exact ((hE l θ).isCompact.image (SimplexCategory.toTop.map θ).hom.continuous).isClosed

end SSet
