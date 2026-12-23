import QOU.Transcendental.MathlibExt.SphereChart
import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Complex.ReImTopology
import BraidKnotOctonion.PLPolygonalLink

/-!
# A triangle is a round circle: `frontier_solidTriangle`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.TriangleCircle`.

Archimedean step: T3 `frontier_solidTriangle`
-/

set_option autoImplicit false

open Metric Set Topology
open QOU.MathlibExt.PL

namespace MathlibExt.SphereChart

/-- The solid triangle with the vertices `0`, `1` and `i`. -/
def solidTriangle : Set ℂ := {z | 0 ≤ z.re ∧ 0 ≤ z.im ∧ z.re + z.im ≤ 1}

theorem frontier_solidTriangle :
    frontier solidTriangle = {z | z ∈ solidTriangle ∧ (z.re = 0 ∨ z.im = 0 ∨ z.re + z.im = 1)} := by
  have hc : IsClosed solidTriangle :=
    (isClosed_le continuous_const Complex.continuous_re).inter ((isClosed_le continuous_const Complex.continuous_im).inter
      (isClosed_le (Complex.continuous_re.add Complex.continuous_im) continuous_const))
  have hi : interior solidTriangle = {z | 0 < z.re ∧ 0 < z.im ∧ z.re + z.im < 1} := by
    refine Subset.antisymm ?_ (interior_maximal (fun z hz => ⟨hz.1.le, hz.2.1.le, hz.2.2.le⟩)
      ((isOpen_lt continuous_const Complex.continuous_re).inter ((isOpen_lt continuous_const Complex.continuous_im).inter
        (isOpen_lt (Complex.continuous_re.add Complex.continuous_im) continuous_const))))
    intro z hz
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
    have key : ∀ v : ℂ, ‖v‖ ≤ 1 → z + ((ε / 2 : ℝ) : ℂ) * v ∈ solidTriangle := fun v hv =>
      interior_subset (hb (by
        rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
        nlinarith [norm_nonneg v]))
    have k1 := (key (-1) (by simp)).1
    have k2 := (key (-Complex.I) (by simp)).2.1
    have k3 := (key 1 (by simp)).2.2
    simp at k1 k2 k3
    exact ⟨by linarith, by linarith, by linarith⟩
  rw [frontier, hc.closure_eq, hi]
  ext z
  simp only [mem_diff, mem_setOf_eq, not_and, not_lt]
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨h, ?_⟩
    rcases h.1.eq_or_lt with a | a
    · exact Or.inl a.symm
    rcases h.2.1.eq_or_lt with b | b
    · exact Or.inr (Or.inl b.symm)
    · exact Or.inr (Or.inr (le_antisymm h.2.2 (h' a b)))
  · rintro ⟨h, h'⟩
    refine ⟨h, fun a b => ?_⟩
    rcases h' with c | c | c <;> linarith

end MathlibExt.SphereChart
