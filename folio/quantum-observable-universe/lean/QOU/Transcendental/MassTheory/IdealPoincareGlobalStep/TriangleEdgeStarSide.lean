/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleEdgeStar

/-!
# The edge star at a point given by its side functions

`tri_edge_star` takes the inner point of the edge `ab` as `a + s (b − a)`, `0 < s < 1`. The
classification of the points of a triangle (`QOU.Core.PlaneTriangle.mem_tri_cases`) gives
an inner point of a side instead by its side functions: `cross (b − a) (y − a) = 0` and the
other two positive. This module restates the edge star in that form: such a `y` is
`a + s (b − a)` with `0 < s < 1`, where `s` is the projection of `y − a` on `b − a`.

Archimedean step: T3 tri_edge_star_side

-- Ref: [ratcliffe] §11.2 (local finiteness at a side); [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.PlaneTriangle

/-- **Edge star, side-function form.** -/
theorem tri_edge_star_side {a b c c' y : ℂ} (ho : 0 < cross (b - a) (c - a))
    (ho' : 0 < cross (a - b) (c' - b)) (hy0 : cross (b - a) (y - a) = 0)
    (hy1 : 0 < cross (c - b) (y - b)) (hy2 : 0 < cross (a - c) (y - c)) :
    (∀ z ∈ tri a b c, z ∈ tri b a c' → cross (b - a) (z - a) = 0) ∧
      ∃ r > 0, Metric.ball y r ⊆ tri a b c ∪ tri b a c' ∧
        ∀ z ∈ Metric.ball y r,
          (0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c)) ∧
            (0 < cross (c' - a) (z - a) ∧ 0 < cross (b - c') (z - c')) := by
  set u := b - a with hu
  set w := y - a with hw
  have hn : 0 < u.re * u.re + u.im * u.im := by
    rcases (Complex.ext_iff.not.mp (show u ≠ 0 by
      rintro h0; rw [h0] at ho; simp [cross] at ho)) with h
    simp only [Complex.zero_re, Complex.zero_im, not_and_or] at h
    rcases h with h | h
    · nlinarith [mul_self_pos.mpr h, mul_self_nonneg u.im]
    · nlinarith [mul_self_pos.mpr h, mul_self_nonneg u.re]
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = (u.re * w.re + u.im * w.im) / (u.re * u.re + u.im * u.im) :=
    ⟨_, rfl⟩
  have hpar : u.re * w.im - u.im * w.re = 0 := hy0
  have hn' : u.re * u.re + u.im * u.im ≠ 0 := hn.ne'
  have hsD : s * (u.re * u.re + u.im * u.im) = u.re * w.re + u.im * w.im := by
    rw [hs]; exact div_mul_cancel₀ _ hn'
  have hre : w.re = s * u.re := by
    apply mul_right_cancel₀ hn'
    linear_combination (-u.im) * hpar - u.re * hsD
  have him : w.im = s * u.im := by
    apply mul_right_cancel₀ hn'
    linear_combination u.re * hpar - u.im * hsD
  have hy : y = a + s * u := by
    have hyw : y = a + w := by rw [hw]; ring
    rw [hyw]
    congr 1
    apply Complex.ext <;> simp [hre, him]
  have e2 : cross (a - c) (y - c) = s * cross (b - a) (c - a) := by
    rw [hy, hu]; simp only [cross, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]; ring
  have e1 : cross (c - b) (y - b) = (1 - s) * cross (b - a) (c - a) := by
    rw [hy, hu]; simp only [cross, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]; ring
  have hs0 : 0 < s := (mul_pos_iff_of_pos_right ho).mp (e2 ▸ hy2)
  have hs1 : s < 1 := by linarith [(mul_pos_iff_of_pos_right ho).mp (e1 ▸ hy1)]
  rw [hy]
  exact tri_edge_star ho ho' hs0 hs1

end QOU.Archimedean.IdealPoincareGlobalStep
