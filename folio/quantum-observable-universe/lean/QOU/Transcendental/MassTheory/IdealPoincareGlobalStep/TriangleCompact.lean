/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlaneTriangle
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.MetricSpace.ProperSpace

/-!
# A positively oriented closed triangle is compact

The closed triangle `tri a b c` is cut out by three closed half-planes, so it is closed. When
`D = cross (b − a) (c − a) > 0`, every point `z` of it satisfies
`D (z − a) = s (b − a) + t (c − a)` with `s = cross (a − c) (z − c) ≥ 0`,
`t = cross (b − a) (z − a) ≥ 0` and `s + t ≤ D` (the three side terms add up to `D`), so
`‖z − a‖ ≤ ‖b − a‖ + ‖c − a‖`: the triangle is bounded, hence compact.

Archimedean step: T3 tri_isCompact

-- Ref: [thurston1978] Ch. 4 (the tiles of a cusp link are compact Euclidean triangles)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.PlaneTriangle

/-- **A positively oriented closed triangle is compact.** -/
theorem tri_isCompact (a b c : ℂ) (ho : 0 < cross (b - a) (c - a)) : IsCompact (tri a b c) := by
  have hcross : ∀ p q : ℂ, Continuous fun z : ℂ => cross (p - q) (z - q) := by
    intro p q
    unfold cross
    fun_prop
  have hclosed : IsClosed (tri a b c) := by
    have e : tri a b c = {z | 0 ≤ cross (b - a) (z - a)} ∩ {z | 0 ≤ cross (c - b) (z - b)} ∩
        {z | 0 ≤ cross (a - c) (z - c)} := by
      ext z; simp [tri, and_assoc]
    rw [e]
    exact ((isClosed_le continuous_const (hcross _ _)).inter
      (isClosed_le continuous_const (hcross _ _))).inter (isClosed_le continuous_const (hcross _ _))
  refine Metric.isCompact_of_isClosed_isBounded hclosed
    ((Metric.isBounded_closedBall (x := a) (r := ‖b - a‖ + ‖c - a‖)).subset ?_)
  intro z hz
  obtain ⟨h1, h2, h3⟩ := hz
  rw [Metric.mem_closedBall, dist_eq_norm]
  set D := cross (b - a) (c - a)
  set s := cross (a - c) (z - c)
  set t := cross (b - a) (z - a)
  have hsum : t + cross (c - b) (z - b) + s = D := side_sum a b c z
  have hid : (D : ℂ) * (z - a) = (s : ℂ) * (b - a) + (t : ℂ) * (c - a) := by
    apply Complex.ext <;>
      simp only [D, s, t, cross, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
        Complex.ofReal_im, Complex.sub_re, Complex.sub_im] <;> ring
  have hn : D * ‖z - a‖ ≤ D * (‖b - a‖ + ‖c - a‖) := by
    have e1 : D * ‖z - a‖ = ‖(D : ℂ) * (z - a)‖ := by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg ho.le]
    rw [e1, hid]
    calc ‖(s : ℂ) * (b - a) + (t : ℂ) * (c - a)‖
        ≤ ‖(s : ℂ) * (b - a)‖ + ‖(t : ℂ) * (c - a)‖ := norm_add_le _ _
      _ = s * ‖b - a‖ + t * ‖c - a‖ := by
          rw [norm_mul, norm_mul, Complex.norm_real, Complex.norm_real,
            Real.norm_of_nonneg h3, Real.norm_of_nonneg h1]
      _ ≤ D * ‖b - a‖ + D * ‖c - a‖ := by
          gcongr <;> linarith
      _ = D * (‖b - a‖ + ‖c - a‖) := by ring
  exact le_of_mul_le_mul_left hn ho

end QOU.Archimedean.IdealPoincareGlobalStep
