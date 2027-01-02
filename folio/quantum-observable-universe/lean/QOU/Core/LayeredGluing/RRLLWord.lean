import QOU.Core.LayeredGluing.Basic
import QOU.Core.LayeredGluing.FoldedSurface
import QOU.Core.RileyMappingTorusLetterGluing
import QOU.Core.WhiteheadTable

/-!
# The four tetrahedra of `Γ_V` are the layers of the word `RRLL`

* `rrll`: the word `RRLL`. Its slope is `(3, 7)` (`bridgeSlope_rrll`), so its six layered tetrahedra are the complement of the
  2-bridge link with the slopes `(1, -1)` and `(3, 7)`, that is `10/3`.
* `rrll_isIso_tvSix`: renumbered, the last three of the six tetrahedra lie round one edge.
* `tvSix_isMove`, `tvFive'_isMove`: two 3–2 moves take the six tetrahedra to five and then to four.
* `tvFour_isIso_vlGluing`: **the four are the gluing `vlGluing` of the tetrahedra of `Γ_V`**, after renaming the tetrahedra and
  their vertices.
* `rl_isIso_vlGluing`: **the layered triangulation of the cyclic word `RL` over the sphere with four punctures is also `vlGluing`**, with no
  move. The letters `R`, `L` are the half twists `σ₁`, `σ₂⁻¹` of the braid group `B₃`, so this is the bundle of the letter `V = σ₁σ₂⁻¹`.
* `Glue.isIso_ofGluing_of`: a renaming of two tables is checked face by face.

All of it is a finite check (`decide`).
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open QOU.Core.IdealGluingCombinatorics

/-- **A renaming of two tables, face by face.** If the renamed face `α t k` of the renamed tetrahedron `e t` is glued to the renamed
partner, with the renamed numbers of the vertices, then the renaming is an isomorphism of the gluings. -/
theorem Glue.isIso_ofGluing_of {n n' : ℕ} {G : Gluing n} {G' : Gluing n'} {e : Fin n ≃ Fin n'} {α : Fin n → Equiv.Perm (Fin 4)}
    (h : ∀ t k, (G'.partner (e t) (α t k)).1 = e (G.partner t k).1 ∧
      ∀ v, G'.perm (e t) (α t k) (α t v) = α (G.partner t k).1 (G.perm t k v)) :
    Glue.IsIso (Glue.ofGluing G) (Glue.ofGluing G') e α := fun t k t' σ => by
  constructor
  · rintro ⟨h1, h2⟩
    subst h1
    refine ⟨(h t k).1, fun v => ?_⟩
    have := (h t k).2 ((α t)⁻¹ v)
    rw [show α t ((α t)⁻¹ v) = v by simp] at this
    rw [this, h2]
    simp [Equiv.Perm.mul_apply]
  · rintro ⟨h1, h2⟩
    have ht : (G.partner t k).1 = t' := e.injective ((h t k).1.symm.trans h1)
    refine ⟨ht, fun v => ?_⟩
    have := ((h t k).2 v).symm.trans (h2 (α t v))
    rw [ht] at this
    simpa [Equiv.Perm.mul_apply] using this

end QOU.Core.SimplexGluing

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing QOU.Core.RileyMappingTorusLetterGluing

/-- The word `RRLL`. -/
def rrll : Fin (2 + 1 + 1) → Bool := ![true, true, false, false]

theorem bridgeSlope_rrll : bridgeSlope rrll = (3, 7) := by decide

/-- The six layered tetrahedra of `RRLL`, renumbered so that the last three lie around one edge. -/
def tvSix : Gluing (3 + 3) where
  partner := ![![(2, 2), (1, 2), (4, 1), (3, 0)], ![(2, 0), (2, 1), (0, 1), (5, 1)], ![(1, 0), (1, 1), (0, 0), (5, 0)], ![(0, 3), (4, 0), (4, 3), (5, 2)], ![(3, 1), (0, 2), (5, 3), (3, 2)], ![(2, 3), (1, 3), (3, 3), (4, 2)]]
  perm := ![![![2, 1, 0, 3], ![1, 2, 3, 0], ![2, 3, 1, 0], ![2, 3, 1, 0]],
    ![![0, 2, 1, 3], ![3, 1, 2, 0], ![3, 0, 1, 2], ![0, 3, 2, 1]],
    ![![0, 2, 1, 3], ![3, 1, 2, 0], ![2, 1, 0, 3], ![1, 2, 3, 0]],
    ![![3, 2, 0, 1], ![1, 0, 2, 3], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 0, 2, 3], ![3, 2, 0, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![3, 0, 1, 2], ![0, 3, 2, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]]]

/-- The five tetrahedra after the first 3–2 move. -/
def tvFive : Gluing (3 + 2) where
  partner := ![![(2, 2), (1, 2), (3, 2), (4, 1)], ![(2, 0), (2, 1), (0, 1), (3, 3)], ![(1, 0), (1, 1), (0, 0), (4, 2)], ![(4, 0), (4, 3), (0, 2), (1, 3)], ![(3, 0), (0, 3), (2, 3), (3, 1)]]
  perm := ![![![2, 1, 0, 3], ![1, 2, 3, 0], ![3, 1, 2, 0], ![3, 2, 0, 1]],
    ![![0, 2, 1, 3], ![3, 1, 2, 0], ![3, 0, 1, 2], ![0, 2, 1, 3]],
    ![![0, 2, 1, 3], ![3, 1, 2, 0], ![2, 1, 0, 3], ![0, 1, 3, 2]],
    ![![0, 1, 3, 2], ![0, 3, 2, 1], ![3, 1, 2, 0], ![0, 2, 1, 3]],
    ![![0, 1, 3, 2], ![2, 3, 1, 0], ![0, 1, 3, 2], ![0, 3, 2, 1]]]

/-- The five tetrahedra renumbered so that the last three lie around one edge. -/
def tvFive' : Gluing (2 + 3) where
  partner := ![![(1, 0), (1, 3), (2, 0), (3, 0)], ![(0, 0), (2, 1), (4, 1), (0, 1)], ![(0, 2), (1, 1), (3, 3), (4, 2)], ![(0, 3), (4, 0), (4, 3), (2, 2)], ![(3, 1), (1, 2), (2, 3), (3, 2)]]
  perm := ![![![0, 1, 3, 2], ![0, 3, 2, 1], ![1, 2, 0, 3], ![1, 3, 2, 0]],
    ![![0, 1, 3, 2], ![0, 1, 2, 3], ![0, 3, 1, 2], ![0, 3, 2, 1]],
    ![![2, 0, 1, 3], ![0, 1, 2, 3], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![3, 0, 2, 1], ![1, 0, 2, 3], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 0, 2, 3], ![0, 2, 3, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]]]

/-- **The four tetrahedra after the second 3–2 move.** -/
def tvFour : Gluing (2 + 2) where
  partner := ![![(1, 0), (1, 3), (3, 1), (3, 3)], ![(0, 0), (2, 1), (2, 3), (0, 1)], ![(3, 0), (1, 1), (3, 2), (1, 2)], ![(2, 0), (0, 2), (2, 2), (0, 3)]]
  perm := ![![![0, 1, 3, 2], ![0, 3, 2, 1], ![0, 3, 1, 2], ![0, 1, 2, 3]],
    ![![0, 1, 3, 2], ![0, 1, 2, 3], ![0, 2, 3, 1], ![0, 3, 2, 1]],
    ![![0, 1, 3, 2], ![0, 1, 2, 3], ![0, 3, 2, 1], ![0, 3, 1, 2]],
    ![![0, 1, 3, 2], ![0, 2, 3, 1], ![0, 3, 2, 1], ![0, 1, 2, 3]]]

/-- The renaming of the six layers: tetrahedra. -/
def e₁ : Fin 6 ≃ Fin (3 + 3) := ⟨![3, 4, 5, 0, 1, 2], ![3, 4, 5, 0, 1, 2], by decide, by decide⟩

/-- The renaming of the six layers: vertices. -/
def α₁ : Fin 6 → Equiv.Perm (Fin 4) := ![⟨![0, 3, 1, 2], ![0, 2, 3, 1], by decide, by decide⟩, ⟨![2, 1, 3, 0], ![3, 1, 0, 2], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩]

def e₂ : Fin (3 + 2) ≃ Fin (2 + 3) := ⟨![2, 3, 4, 0, 1], ![3, 4, 0, 1, 2], by decide, by decide⟩

def α₂ : Fin (3 + 2) → Equiv.Perm (Fin 4) := ![⟨![3, 2, 0, 1], ![2, 3, 1, 0], by decide, by decide⟩, ⟨![1, 2, 3, 0], ![3, 0, 1, 2], by decide, by decide⟩, ⟨![0, 3, 2, 1], ![0, 3, 2, 1], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩, ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩]

def e₃ : Fin (2 + 2) ≃ Fin 4 := ⟨![0, 3, 2, 1], ![0, 3, 2, 1], by decide, by decide⟩

def α₃ : Fin (2 + 2) → Equiv.Perm (Fin 4) := ![⟨![0, 3, 1, 2], ![0, 2, 3, 1], by decide, by decide⟩, ⟨![0, 2, 3, 1], ![0, 3, 1, 2], by decide, by decide⟩, ⟨![0, 1, 3, 2], ![0, 1, 3, 2], by decide, by decide⟩, ⟨![0, 2, 1, 3], ![0, 2, 1, 3], by decide, by decide⟩]

/-- **Renumbered, the last three layers of `RRLL` lie round one edge.** -/
theorem rrll_isIso_tvSix : Glue.IsIso (Glue.ofGluing (folded rrll)) (Glue.ofGluing tvSix) e₁ α₁ :=
  Glue.isIso_ofGluing_of (by decide)

/-- **The first 3–2 move.** -/
theorem tvSix_isMove : Glue.IsMove (Glue.ofSplit (m := 3) (k := 3) tvSix) (Glue.ofSplit (m := 3) (k := 2) tvFive) :=
  Glue.isMove_ofGluing (by decide) (by decide) (by decide) (by decide)

theorem tvFive_isIso : Glue.IsIso (Glue.ofGluing tvFive) (Glue.ofGluing tvFive') e₂ α₂ :=
  Glue.isIso_ofGluing_of (by decide)

/-- **The second 3–2 move.** -/
theorem tvFive'_isMove : Glue.IsMove (Glue.ofSplit (m := 2) (k := 3) tvFive') (Glue.ofSplit (m := 2) (k := 2) tvFour) :=
  Glue.isMove_ofGluing (by decide) (by decide) (by decide) (by decide)

/-- **The four tetrahedra left are those of `Γ_V`.** -/
theorem tvFour_isIso_vlGluing : Glue.IsIso (Glue.ofGluing tvFour) (Glue.ofGluing vlGluing) e₃ α₃ :=
  Glue.isIso_ofGluing_of (by decide)

/-- The renaming of the layers of `RL`: tetrahedra. -/
def e₄ : Fin (2 * 2) ≃ Fin 4 := ⟨![0, 2, 1, 3], ![0, 2, 1, 3], by decide, by decide⟩

/-- The renaming of the layers of `RL`: vertices. -/
def α₄ : Fin (2 * 2) → Equiv.Perm (Fin 4) := ![⟨![0, 1, 3, 2], ![0, 1, 3, 2], by decide, by decide⟩,
  ⟨![3, 1, 2, 0], ![3, 1, 2, 0], by decide, by decide⟩, ⟨![0, 3, 2, 1], ![0, 3, 2, 1], by decide, by decide⟩,
  ⟨![3, 1, 2, 0], ![3, 1, 2, 0], by decide, by decide⟩]

/-- **The layered triangulation of the cyclic word `RL` is the gluing of the tetrahedra of `Γ_V`.** -/
theorem rl_isIso_vlGluing :
    Glue.IsIso (Glue.ofGluing (layered (finRotate 2) ![true, false])) (Glue.ofGluing vlGluing) e₄ α₄ :=
  Glue.isIso_ofGluing_of (by decide)

end QOU.Core.LayeredGluing
