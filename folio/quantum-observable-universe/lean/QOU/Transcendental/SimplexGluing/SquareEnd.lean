import QOU.Core.FoldedProduct
import QOU.Transcendental.SimplexGluing.SquareFold

/-!
# SimplexGluing: a folded end, drawn by a linear map

* `square_end`: let a surface be drawn on the pillowcase without its corners by the triangles `draw s`, moved by `T`, and let it be folded as by
  `swapTri`, up to the names of the triangles and their vertices. Then the folding is the folding of the strips of `isFan_square`, moved by `T`.

Archimedean step: T3 `square_end`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point LayeredGluing

/-- **A folded end is the folding of the strips of the two squares.** -/
theorem square_end {Z : Type} {ν : Fin 4 → Point (Fin 3) ℝ 2 → Z} {φ : Fin 4 → Fin 4} {τ : Fin 4 → Equiv.Perm (Fin 3)}
    (T : Pillowcase ℝ ≃ Pillowcase ℝ) (hT : ∀ z, (T z).IsCorner ↔ z.IsCorner) (σ : Equiv.Perm (Fin 4)) (π : Fin 4 → Equiv.Perm (Fin 3))
    (hσ : ∀ s, σ (φ s) = swapTri (σ s)) (hπ : ∀ s, π (φ s) * τ s = π s) (h : Z ≃ OpenPillow)
    (hν : ∀ s (a : Point (Fin 3) ℝ 2), (h (ν s a)).1 = T (Pillowcase.mk (draw (σ s) (a.map (π s)).coord))) (z z' : OpenPillow) :
    Relation.EqvGen (fun y y' => foldOf ν φ (fun s a => a.map (τ s)) (h.symm y) (h.symm y')) z z' ↔
      (isFan_square.1.transport T hT).fold z.1 z'.1 := by
  have open' : ∀ z : OpenPillow, ¬(T.symm z.1).IsCorner := fun z hc => z.2 (by rw [← hT, T.apply_symm_apply] at hc; exact hc)
  let g : OpenPillow → OpenPillow := fun z => ⟨T.symm z.1, open' z⟩
  let g' : OpenPillow → OpenPillow := fun z => ⟨T z.1, fun hc => z.2 ((hT _).1 hc)⟩
  have gg : ∀ z, g' (g z) = z := fun z => Subtype.ext (T.apply_symm_apply _)
  have hk : ∀ s (a : Point (Fin 3) ℝ 2), (g (h (ν s a))).1 = Pillowcase.mk (draw (σ s) (a.map (π s)).coord) := fun s a => by
    change T.symm _ = _; rw [hν, T.symm_apply_apply]
  have push : ∀ {X X' : Type} {r : X → X → Prop} {r' : X' → X' → Prop} (g : X → X'), (∀ x y, r x y → r' (g x) (g y)) → ∀ x y,
      Relation.EqvGen r x y → Relation.EqvGen r' (g x) (g y) := by
    intro X X' r r' g hg x y e
    induction e with
    | rel _ _ h => exact .rel _ _ (hg _ _ h)
    | refl => exact .refl _
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans _ _ _ ih'
  have mm : ∀ (a : Point (Fin 3) ℝ 2) s, (a.map (τ s)).map (π (φ s)) = a.map (π s) := fun a s => (congrArg a.map (hπ s) : a.map (π (φ s) * τ s) = _)
  have tr := (isFan_square.1.transport_iff T hT (T.symm z.1) (T.symm z'.1)).1
  rw [T.apply_symm_apply, T.apply_symm_apply] at tr
  refine Iff.trans ?_ ((square_fold.2 (g z) (g z')).trans tr.symm)
  constructor
  · refine push g ?_ z z'
    rintro y y' ⟨s, a, e, e'⟩
    obtain rfl := (Equiv.symm_apply_eq _).1 e
    obtain rfl := (Equiv.symm_apply_eq _).1 e'
    exact ⟨σ s, a.map (π s), hk s a, by rw [hk, hσ, mm]⟩
  · intro e
    have := push g' (r' := fun y y' => foldOf ν φ (fun s a => a.map (τ s)) (h.symm y) (h.symm y')) ?_ _ _ e
    · rwa [gg, gg] at this
    · rintro x y ⟨s, a, e, e'⟩
      obtain ⟨s, rfl⟩ := σ.surjective s
      obtain ⟨a, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (π s) = a :=
        ⟨a.map (π s)⁻¹, Point.ext (funext fun i => congrArg a.coord ((π s).apply_symm_apply i))⟩
      refine ⟨s, a, h.symm_apply_eq.2 (Subtype.ext ?_), h.symm_apply_eq.2 (Subtype.ext ?_)⟩
      · rw [hν]; exact congrArg T e
      · rw [hν, hσ, mm]; exact congrArg T e'

end QOU.Core.SimplexGluing
