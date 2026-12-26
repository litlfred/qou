import QOU.Core.RowTable
import QOU.Core.SurfaceBlock

/-!
# QOU.Core.EndTable — the first and the last surface of a word in one normal form

`endFun` glues four triangles so that the triangles 0 and 2, and 1 and 3, are exchanged by a folding that keeps the
names of the vertices.

* `endFun_isSurf`: this is a closed surface.
* `endFun_first`: the surface `block₂ b`, with the folding `foldφ₀ b`, `foldτ₀ b`, has this form, after the triangles
  are renamed by `endπ b` and the vertices by `firstρ b`.
* `endFun_last`: the same for `block₁ b`, `foldφ₁ b`, `foldτ₁ b`, and `lastρ b`.
* `IsMarked.reindex`: a triangulation stays one when its triangles are renamed.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- Four triangles at a folded end. The vertices `0, 1, 2` are `a, b, h` in `exists_triangle_charts`. -/
def endFun : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3) :=
  ![![(1, 1), (2, 1), (1, 1)], ![(0, 1), (2, Equiv.swap 1 2), (0, 1)],
    ![(3, 1), (0, 1), (1, Equiv.swap 1 2)], ![(2, 1), (3, Equiv.swap 1 2), (3, Equiv.swap 1 2)]]

/-- The four triangles at a folded end form a closed surface. -/
theorem endFun_isSurf : Glue.IsSurf (Glue.ofFun endFun) where
  symm {s k s' σ} h := by
    have key : ∀ s k, endFun (endFun s k).1 ((endFun s k).2 k) = (s, (endFun s k).2⁻¹) := by decide
    have := key s k
    rwa [show endFun s k = (s', σ) from h] at this
  unique h h' := Prod.mk.inj ((h : endFun _ _ = _).symm.trans h')
  total s k := ⟨_, _, rfl⟩
  ne {s k s' σ} h := by
    have key : ∀ s k, ((endFun s k).1, (endFun s k).2 k) ≠ (s, k) := by decide
    have := key s k
    rwa [show endFun s k = (s', σ) from h] at this

/-- The names of the triangles at the first and at the last end. -/
def endπ (b : Bool) : Equiv.Perm (Fin 4) :=
  if b then ⟨![2, 3, 1, 0], ![3, 2, 0, 1], by decide, by decide⟩ else 1

/-- The names of the vertices at the first end. -/
def firstρ (b : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  ![finRotate 3, 1, finRotate 3, if b then (finRotate 3)⁻¹ else Equiv.swap 0 2]

/-- The names of the vertices at the last end. -/
def lastρ (b : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  ![Equiv.swap 0 1, Equiv.swap 0 1, if b then Equiv.swap 0 2 else (finRotate 3)⁻¹,
    if b then Equiv.swap 0 2 else (finRotate 3)⁻¹]

/-- The first surface of a word, with its folding, in the normal form. -/
theorem endFun_first (b : Bool) (s : Fin 4) : (∀ k, Glue.block₂ b (endπ b s) (firstρ b s k) =
      (endπ b (endFun s k).1, firstρ b (endFun s k).1 * (endFun s k).2 * (firstρ b s)⁻¹)) ∧
    foldφ₀ b (endπ b s) = endπ b (s + 2) ∧ foldτ₀ b (endπ b s) * firstρ b s = firstρ b (s + 2) := by
  revert b s; decide

/-- The last surface of a word, with its folding, in the normal form. -/
theorem endFun_last (b : Bool) (s : Fin 4) : (∀ k, Glue.block₁ b (endπ b s) (lastρ b s k) =
      (endπ b (endFun s k).1, lastρ b (endFun s k).1 * (endFun s k).2 * (lastρ b s)⁻¹)) ∧
    foldφ₁ b (endπ b s) = endπ b (s + 2) ∧ foldτ₁ b (endπ b s) * lastρ b s = lastρ b (s + 2) := by
  revert b s; decide

variable {S R : Type*} [CommRing R] [LinearOrder R]

/-- A triangulation stays one when its triangles are renamed. -/
theorem IsMarked.reindex {Z : Type*} {μ : S → Point (Fin 3) R 2 → Z} (h : IsMarked μ) (π : Equiv.Perm S) :
    IsMarked fun s => μ (π s) where
  one ha e := by
    obtain ⟨h1, h2⟩ := h.one ha e
    exact ⟨π.injective h1, h2⟩
  two u v w huv huw := by
    have key : ∀ {u v : S × Point (Fin 3) R 2}, (π u.1, u.2) = (π v.1, v.2) → u = v := fun e =>
      Prod.ext (π.injective (Prod.mk.inj e).1) (Prod.mk.inj e).2
    exact (h.two (π u.1, u.2) (π v.1, v.2) (π w.1, w.2) huv huw).imp key (Or.imp key key)
  surj z := by
    obtain ⟨s, a, e⟩ := h.surj z
    exact ⟨π.symm s, a, by rw [π.apply_symm_apply]; exact e⟩

/-- A triangulation that respects a gluing, after renaming. -/
theorem Respects.rename {Z : Type*} {e e' : S → Fin 3 → S × Equiv.Perm (Fin 3)} {μ : S → Point (Fin 3) R 2 → Z}
    (h : Respects R (Glue.ofFun e) μ) {π : Equiv.Perm S} {ρ : S → Equiv.Perm (Fin 3)}
    (he : ∀ s k, e (π s) (ρ s k) = (π (e' s k).1, ρ (e' s k).1 * (e' s k).2 * (ρ s)⁻¹)) :
    Respects R (Glue.ofFun e') fun s a => μ (π s) (a.map (ρ s)) := by
  intro s k s' σ hE a ha
  have h1 := he s k
  rw [show e' s k = (s', σ) from hE] at h1
  refine (h _ _ _ _ h1 (a.map (ρ s)) ((Point.map_coord _ _ _).trans ha)).trans ?_
  refine congrArg _ (Point.ext (funext fun i => congrArg a.coord ?_))
  change ((ρ s)⁻¹ * (ρ s' * σ * (ρ s)⁻¹)⁻¹) i = (σ⁻¹ * (ρ s')⁻¹) i
  exact Equiv.congr_fun (by group) i

end QOU.Core.SimplexGluing
