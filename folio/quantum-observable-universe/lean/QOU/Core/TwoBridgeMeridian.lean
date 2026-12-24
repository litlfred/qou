import QOU.Core.TwoBridgeCuspCurve
import QOU.Core.TwoBridgeFlatClassification

/-!
# QOU.Core.TwoBridgeMeridian — the closed cusp curve is a meridian in the knot group

`Word.cuspPath_meridian` gives a closed curve in the link of the ideal vertex of the collapsed
2-bridge triangulation whose holonomy is the quotient of the two sides of the completeness equation
used in the 1-loop invariant. Here we compute its element in the knot group.

`Word.meridian_element`: for the flat cocycle of a Dehn labelling `r` of the regions, the element
of this curve is `(r.reg 1)⁻¹ · r.outer b`, where `b` is the letter of the crossing `1`: down
through the region below the crossing `1` and up through the outer region beside it. These two regions
lie on the two sides of the strand that leaves the crossing `1` as the under-strand, so the element is
the Wirtinger generator of this strand: a meridian of the knot. Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {M : Type*} [CommGroup M]
  {Γ : Type*} [Group Γ]

/-- The regions below the crossing `1` and beside it are the two sides of the under-strand that leaves
the crossing `1`: they are seen at the corners `S_1` and `O_1`, which share the half-edge of the
under-strand. -/
theorem south_outer_half (b : Bool) :
    (south b = outerCorner b + 1 ∧ (south b).val % 2 = 0) ∨
      (outerCorner b = south b + 1 ∧ (outerCorner b).val % 2 = 0) := by
  revert b; decide

/-- **The closed cusp curve has the element of a meridian**, and its holonomy is the quotient of the two
sides of the completeness equation. -/
theorem meridian_element (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    {r : RegionLabels n Γ} {c : w.FlatCocycle Γ}
    (hc : ∀ x y f g σ, w.Table one p x f y g σ → c.el x f = dehnEl w r one x f)
    {t : Fin (n + 1)} (ht : w.First one t) (htp : t ≤ p) :
    w.CuspPath s c.el (w.S one, 0, fa (w.letter one)) (w.S one, 0, fa (w.letter one))
      (pw (w.letter one)
        (s (w.S one) 0 * (s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0)⁻¹))
      ((r.reg one)⁻¹ * r.outer (w.letter one)) := by
  have hel : ∀ m, one < m → m < t → c.el (w.I m) 0 = 1 := fun m a b => by
    have hv := Fin.lt_def.1 b
    have hn := t.isLt
    obtain ⟨j, hij, hj⟩ : ∃ j : Fin (n + 1), m.val + 1 = j.val ∧ j ≤ t :=
      ⟨⟨m.val + 1, by omega⟩, rfl, Fin.le_def.2 hv⟩
    have hm : w.letter m = w.letter one := by
      by_contra e; exact absurd (ht.2.2 m a e) (not_le.2 b)
    by_cases hl : w.letter j = w.letter m
    · have hjt : j < t := hj.lt_of_ne (by rintro rfl; exact ht.2.1 (hl.trans hm))
      rw [hc _ _ _ _ _ (Table.middle_II hij a (hjt.trans_le htp) hl), dehnEl_I]
    · rw [hc _ _ _ _ _ (Table.middle_IN hij a (hj.trans htp) hl), dehnEl_I]
  have q := cuspPath_meridian h s c.el ht htp hel
  have t1 := Table.first_outer (w := w) (p := p) ht.1 ht.2.1 ht.2.2
  have e1 : c.el (w.N t) 0 = (underFirst w r one)⁻¹ := by
    rw [FlatCocycle.el_back h c t1, hc _ _ _ _ _ t1, dehnEl_S_first]
  have e2 : c.el (w.S one) (fb (w.letter one)) = underS w r one := by
    have hv := h.one_val
    have hlt := Fin.lt_def.1 h.one_lt
    have hp := p.isLt
    obtain ⟨j, hij⟩ : ∃ j : Fin (n + 1), one.val + 1 = j.val := ⟨⟨one.val + 1, by omega⟩, rfl⟩
    by_cases hl : w.letter j = w.letter one
    · rw [hc _ _ _ _ _ (Table.first_inner_I hij hl), dehnEl_S_fb]
    · rw [hc _ _ _ _ _ (Table.first_inner_N hij hl), dehnEl_S_fb]
  have e3 : underS w r one * (underFirst w r one)⁻¹ = (r.reg one)⁻¹ * r.outer (w.letter one) := by
    rw [underS, underFirst, r.above_zero (before_one h.one_val _)]; group
  rw [e1, e2, e3] at q
  exact q

end Word

end QOU.Core.OctahedralGluing
