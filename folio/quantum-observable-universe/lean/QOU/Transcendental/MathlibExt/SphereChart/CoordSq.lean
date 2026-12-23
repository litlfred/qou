import MathlibExt.ChartDenominator
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# ℝ³ in the three-sphere: `coord_sq`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `coord_sq`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

/-- The three-sphere in `ℂ²`. -/
abbrev S3 := sphere (0 : WithLp 2 (ℂ × ℂ)) 1

/-- **Inverse stereographic projection** `ℝ³ → S³ ⊂ ℂ²`. The unit circle in the plane `x₂ = 0` goes onto the great circle
`{b = 0}`, and the plane `x₂ = 0` goes to `Re b = 0`. -/
noncomputable def chart (p : Fin 3 → ℝ) : S3 :=
  ⟨WithLp.toLp 2 (⟨2 * p 0 / den p, 2 * p 1 / den p⟩, ⟨2 * p 2 / den p, (den p - 2) / den p⟩), by
    have h := (den_pos p).ne'
    rw [mem_sphere_zero_iff_norm, ← pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero,
      WithLp.prod_norm_sq_eq_of_L2]
    simp only [WithLp.toLp_fst, WithLp.toLp_snd, Complex.sq_norm, Complex.normSq_mk]
    field_simp
    unfold den
    ring⟩

/-- The point at infinity. -/
noncomputable def pole : S3 := ⟨WithLp.toLp 2 (0, Complex.I), by
  rw [mem_sphere_zero_iff_norm, ← pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero, WithLp.prod_norm_sq_eq_of_L2]
  simp⟩

theorem coord_sq (x : S3) :
    x.1.fst.re ^ 2 + x.1.fst.im ^ 2 + x.1.snd.re ^ 2 + x.1.snd.im ^ 2 = 1 := by
  have h : ‖x.1‖ ^ 2 = 1 := by rw [mem_sphere_zero_iff_norm.mp x.2, one_pow]
  rw [WithLp.prod_norm_sq_eq_of_L2, Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply] at h
  linarith

end MathlibExt.SphereChart
