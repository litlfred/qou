/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Order.Field

/-!
# Two triangles across an edge cover a disc round an inner point of the edge

Triangles in the link plane `ℂ` are written by three half-planes. With
`cross u w = Im(ū w)` (positive when `w` turns left from `u`), the closed triangle on the
left of `a → b → c` is

  `tri a b c = {z | 0 ≤ cross (b − a) (z − a), 0 ≤ cross (c − b) (z − b), 0 ≤ cross (a − c) (z − c)}`.

Take two positively oriented triangles `a b c` and `b a c'` that share the edge `ab`, run in
opposite directions (a face crossing reverses it). Let `y = a + s (b − a)` with `0 < s < 1`
be an inner point of the edge. Then:

* the two triangles meet only on the line `ab`;
* some disc round `y` lies in their union;
* on that disc the other two sides of each triangle are strict, so no other edge of either
  triangle meets the disc.

This is the local star at an edge point of the developed cusp link: the two-dimensional
face step (P1).

Archimedean step: T3 tri_edge_star

-- Ref: [ratcliffe] §11.2 (local finiteness at a side); [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Metric

/-- `Im(ū w)`: positive when `w` points to the left of `u`. -/
def cross (u w : ℂ) : ℝ := u.re * w.im - u.im * w.re

/-- The closed triangle on the left of `a → b → c`. -/
def tri (a b c : ℂ) : Set ℂ :=
  {z | 0 ≤ cross (b - a) (z - a) ∧ 0 ≤ cross (c - b) (z - b) ∧ 0 ≤ cross (a - c) (z - c)}

/-- **Edge star.** Two positively oriented triangles across the edge `ab` meet only on the
line `ab`, and cover a disc round any inner point of `ab`, on which their other sides are
strict. -/
theorem tri_edge_star {a b c c' : ℂ} (ho : 0 < cross (b - a) (c - a))
    (ho' : 0 < cross (a - b) (c' - b)) {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1) :
    (∀ z ∈ tri a b c, z ∈ tri b a c' → cross (b - a) (z - a) = 0) ∧
      ∃ r > 0, Metric.ball (a + s * (b - a)) r ⊆ tri a b c ∪ tri b a c' ∧
        ∀ z ∈ Metric.ball (a + s * (b - a)) r,
          (0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c)) ∧
            (0 < cross (c' - a) (z - a) ∧ 0 < cross (b - c') (z - c')) := by
  set y := a + s * (b - a) with hy
  -- The four side functions are continuous and strictly positive at `y`.
  have hcont : ∀ u v : ℂ, Continuous fun z : ℂ => cross u (z - v) := by
    intro u v
    unfold cross
    fun_prop
  have h1 : 0 < cross (c - b) (y - b) := by
    simp only [cross, hy, Complex.sub_re, Complex.add_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.sub_im, Complex.add_im, Complex.mul_im] at ho ⊢
    nlinarith [mul_pos (sub_pos.mpr hs1) ho]
  have h2 : 0 < cross (a - c) (y - c) := by
    simp only [cross, hy, Complex.sub_re, Complex.add_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.sub_im, Complex.add_im, Complex.mul_im] at ho ⊢
    nlinarith [mul_pos hs0 ho]
  have h3 : 0 < cross (c' - a) (y - a) := by
    simp only [cross, hy, Complex.sub_re, Complex.add_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.sub_im, Complex.add_im, Complex.mul_im] at ho' ⊢
    nlinarith [mul_pos (sub_pos.mpr hs1) ho']
  have h4 : 0 < cross (b - c') (y - c') := by
    simp only [cross, hy, Complex.sub_re, Complex.add_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.sub_im, Complex.add_im, Complex.mul_im] at ho' ⊢
    nlinarith [mul_pos hs0 ho']
  refine ⟨fun z hz hz' => ?_, ?_⟩
  · have e1 := hz.1
    have e2 := hz'.1
    simp only [cross, Complex.sub_re, Complex.sub_im] at e1 e2 ⊢
    nlinarith
  -- A disc on which all four strict inequalities hold.
  have hopen : IsOpen {z : ℂ | 0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c) ∧
      0 < cross (c' - a) (z - a) ∧ 0 < cross (b - c') (z - c')} :=
    (isOpen_lt continuous_const (hcont _ _)).inter ((isOpen_lt continuous_const (hcont _ _)).inter
      ((isOpen_lt continuous_const (hcont _ _)).inter (isOpen_lt continuous_const (hcont _ _))))
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopen y ⟨h1, h2, h3, h4⟩
  refine ⟨r, hr, fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨g1, g2, g3, g4⟩ := hball hz
    rcases le_total 0 (cross (b - a) (z - a)) with hab | hab
    · exact Or.inl ⟨hab, g1.le, g2.le⟩
    · refine Or.inr ⟨?_, g3.le, g4.le⟩
      simp only [cross, Complex.sub_re, Complex.sub_im] at hab ⊢
      nlinarith
  · obtain ⟨g1, g2, g3, g4⟩ := hball hz
    exact ⟨⟨g1, g2⟩, ⟨g3, g4⟩⟩

end QOU.Archimedean.IdealPoincareGlobalStep
