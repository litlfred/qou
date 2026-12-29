/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.SimplexSplit

set_option autoImplicit false

/-!
# Two balls glued along a ball in their boundaries

`IsBallPair.glue`: let `X` and `Y` be `(n+1)`-balls whose boundary spheres are unions `A ∪ A'` and
`A ∪ B'` of two `n`-balls with a common boundary. If `X` and `Y` meet only in `A`, then `X ∪ Y` is an
`(n+1)`-ball with boundary `A' ∪ B'`.

The model is a simplex cut into two simplices along a common facet (`exists_split`). First `X` is
carried to the first half with `A` on the common facet; then the map on `A` is extended over `B'`, and
from the boundary of `Y` over `Y`. Each extension is a cone extension.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

omit [IsStrictOrderedRing 𝕜] in
/-- Two homeomorphisms that agree on the common parts are restrictions of one pair of maps. -/
lemma PLHomeoOn.exists_glue {u u' : E → F} {v v' : F → E} {X Y : Set E} {X' Y' : Set F}
    (h : PLHomeoOn 𝕜 u v X X') (_h' : PLHomeoOn 𝕜 u' v' Y Y') (hu : EqOn u u' (X ∩ Y))
    (hv : EqOn v v' (X' ∩ Y')) :
    ∃ (U : E → F) (V : F → E), EqOn U u X ∧ EqOn U u' Y ∧ EqOn V v X' ∧ EqOn V v' Y' := by
  obtain ⟨_⟩ := h.isPL.nonempty_decidable
  obtain ⟨_⟩ := h.isPL_inv.nonempty_decidable
  refine ⟨X.piecewise u u', X'.piecewise v v', piecewise_eqOn _ _ _, fun x hx => ?_,
    piecewise_eqOn _ _ _, fun x hx => ?_⟩
  · by_cases hxX : x ∈ X
    · rw [piecewise_eq_of_mem _ _ _ hxX, hu ⟨hxX, hx⟩]
    · rw [piecewise_eq_of_notMem _ _ _ hxX]
  · by_cases hxX : x ∈ X'
    · rw [piecewise_eq_of_mem _ _ _ hxX, hv ⟨hxX, hx⟩]
    · rw [piecewise_eq_of_notMem _ _ _ hxX]

/-- **Two balls glued along a ball in their boundaries.** -/
theorem IsBallPair.glue {n : ℕ} {X Y A A' B' P : Set E}
    (hX : IsBallPair 𝕜 (n + 1) X (A ∪ A')) (hY : IsBallPair 𝕜 (n + 1) Y (A ∪ B'))
    (hA : IsBallPair 𝕜 n A P) (hA' : IsBallPair 𝕜 n A' P) (hB' : IsBallPair 𝕜 n B' P)
    (hAA' : A ∩ A' ⊆ P) (hAB' : A ∩ B' ⊆ P) (hXY : X ∩ Y ⊆ A) :
    IsBallPair 𝕜 (n + 1) (X ∪ Y) (A' ∪ B') := by
  obtain ⟨b₁, b₂, b, hf, hfb, hu, hi, hr⟩ := exists_split 𝕜 n
  have e : Option (Option (Fin n)) ≃ Option (Fin (n + 1)) := Equiv.optionCongr (finSuccEquiv n).symm
  have s₁ := isBallPair_simplex b₁ e
  have s₂ := isBallPair_simplex b₂ e
  have s := isBallPair_simplex b e
  rw [simplexBd_eq, union_comm] at s₁ s₂
  have hfi : ∀ c : AffineBasis (Option (Option (Fin n))) 𝕜 (Fin (n + 1) → 𝕜),
      facet c none ∩ restBd c ⊆ facetBd c := fun c => by
    rw [inter_comm]; exact (restBd_inter_facet c).subset
  -- `X` goes to the first half
  obtain ⟨u, v, h, hA1, hA1', hP1⟩ := exists_homeo_of_two_balls hA hA' hAA' (isBallPair_facet b₁)
    (isBallPair_rest b₁) (hfi b₁)
  obtain ⟨U₁, V₁, hU₁, -, hUe, hVe⟩ := hX.extend s₁ h
  have a1 := hA1.congr (hUe.mono subset_union_left) (hVe.mono subset_union_left)
  have a2 := hA1'.congr (hUe.mono subset_union_right) (hVe.mono subset_union_right)
  have a3 := hP1.congr (hUe.mono (hA.subset.trans subset_union_left))
    (hVe.mono ((isBallPair_facet b₁).subset.trans subset_union_left))
  rw [hf] at a1
  rw [hfb] at a3
  -- the map on `A` is extended over `B'`
  obtain ⟨u', v', hB1, -, he, he'⟩ := hB'.extend (isBallPair_rest b₂) a3
  obtain ⟨w, z, w1, w2, z1, z2⟩ := a1.exists_glue hB1 (fun x hx => (he (hAB' hx)).symm)
    fun x hx => (he' (hfi b₂ hx)).symm
  -- and then over `Y`
  obtain ⟨U₂, V₂, hU₂, -, hWe, hZe⟩ := hY.extend s₂ ((a1.congr w1 z1).union (hB1.congr w2 z2))
  have c1 : EqOn U₂ U₁ A := (hWe.mono subset_union_left).trans w1
  have c2 : EqOn V₂ V₁ (facet b₂ none) := (hZe.mono subset_union_left).trans z1
  have c3 : PLHomeoOn 𝕜 U₂ V₂ B' (restBd b₂) := (hB1.congr w2 z2).congr
    (hWe.mono subset_union_right) (hZe.mono subset_union_right)
  obtain ⟨U, V, t1, t2, t3, t4⟩ := hU₁.exists_glue hU₂ (fun x hx => (c1 (hXY hx)).symm)
    fun x hx => (c2 (hf ▸ hi hx)).symm
  have q1 := (hU₁.congr t1 t3).union (hU₂.congr t2 t4)
  have q2 := (a2.congr (t1.mono (subset_union_right.trans hX.subset))
    (t3.mono (subset_union_right.trans s₁.subset))).union
    (c3.congr (t2.mono (subset_union_right.trans hY.subset))
      (t4.mono (subset_union_right.trans s₂.subset)))
  rw [hu] at q1
  rw [hr] at q2
  exact s.map q1.symm q2.symm

end QOU.MathlibExt.PL
