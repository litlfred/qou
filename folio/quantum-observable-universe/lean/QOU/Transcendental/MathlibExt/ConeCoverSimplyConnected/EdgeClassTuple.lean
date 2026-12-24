import QOU.MathlibExt.ConeCoverSimplyConnected.MapToPointIncl

/-!
# ConeCoverSimplyConnected: `edgeClass_tuple`

* `edgeClass_tuple`

Archimedean step: T3 `edgeClass_tuple`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace nerveCover

variable {P Q A : Type u} [Group P] [Group Q] [Group A] (π : P →* Q)

variable {π}

variable {Z : Type u} [TopologicalSpace Z] (φ : C(toTop.obj (nerveCover π), Z))

theorem edgeClass_tuple {n : ℕ} (c : Fin (n + 1) → P) {i j : Fin (n + 1)} (hij : i ≤ j)
    {d e : P} (hd : c i = d) (he : c j = e)
    {v v' : (nerveCover π) _⦋0⦌} (h : vert (tuple π c) i = v) (h' : vert (tuple π c) j = v')
    (k : vert (tuple π ![d, e]) 0 = v) (k' : vert (tuple π ![d, e]) 1 = v') :
    edgeClass φ (tuple π c) i j h h' = edgeClass φ (tuple π ![d, e]) 0 1 k k' := by
  subst hd he
  let θ : ⦋1⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨![i, j], by
    intro a b hab
    fin_cases a <;> fin_cases b
    · exact le_rfl
    · exact hij
    · exact absurd hab (by decide)
    · exact le_rfl⟩
  have e : (nerveCover π).map θ.op (tuple π c) = tuple π ![c i, c j] := by
    have : c ∘ θ.toOrderHom = ![c i, c j] := by
      funext a; fin_cases a <;> rfl
    rw [← this]; rfl
  subst h h'
  revert k k'
  rw [← e]
  intro k k'
  exact (edgeClass_map φ θ (tuple π c) 0 1 k k').symm

end nerveCover

end SSet
