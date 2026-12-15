/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# Polar data of points turning round a centre

Let the points `p 0, p 1, …` turn round `v`: `p (s + 1) − v = r_s e^{iθ_s} (p s − v)` with
`r_s > 0`, and `p 0 ≠ v`. Then `p s = v + ρ_s (cos φ_s, sin φ_s)` with `ρ_s = |p s − v| > 0`
and `φ_{s+1} = φ_s + θ_s` (`φ_0 = arg (p 0 − v)`). This is the polar form that
`tri_vertex_star` asks of the far vertices of the tiles round a link vertex, where the
turns are the corner turns of the link triangles (`QOU.Core.CuspLinkTurn.Turn.shadow_sub`).

Archimedean step: T3 polar_of_turns

-- Ref: [thurston1978] Ch. 4 (developing the link round a vertex)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex

/-- **Points turning round a centre have polar data whose angles add the turns.** -/
theorem polar_of_turns (v : ℂ) (p : ℕ → ℂ) (r θ : ℕ → ℝ) (hr : ∀ s, 0 < r s) (hp0 : p 0 ≠ v)
    (hturn : ∀ s, p (s + 1) - v = ((r s : ℂ) * Complex.exp (↑(θ s) * I)) * (p s - v)) :
    ∃ ρ φ : ℕ → ℝ, (∀ s, 0 < ρ s) ∧ (∀ s, φ (s + 1) = φ s + θ s) ∧
      ∀ s, p s = v + (ρ s : ℂ) * ⟨Real.cos (φ s), Real.sin (φ s)⟩ := by
  let φ : ℕ → ℝ := fun s => arg (p 0 - v) + ∑ t ∈ Finset.range s, θ t
  have hne : ∀ s, p s - v ≠ 0 := by
    intro s
    induction s with
    | zero => exact sub_ne_zero.mpr hp0
    | succ s ih =>
      rw [hturn]
      refine mul_ne_zero (mul_ne_zero ?_ (Complex.exp_ne_zero _)) ih
      exact_mod_cast (hr s).ne'
  have hpol : ∀ s, p s - v = (‖p s - v‖ : ℂ) * Complex.exp (↑(φ s) * I) := by
    intro s
    induction s with
    | zero =>
      simp only [φ, Finset.range_zero, Finset.sum_empty, add_zero]
      exact (Complex.norm_mul_exp_arg_mul_I _).symm
    | succ s ih =>
      have hn : ‖p (s + 1) - v‖ = r s * ‖p s - v‖ := by
        rw [hturn, norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one,
          Complex.norm_real, Real.norm_eq_abs, abs_of_pos (hr s)]
      have hφ : φ (s + 1) = φ s + θ s := by
        simp only [φ, Finset.sum_range_succ]; ring
      rw [hn, hφ]
      conv_lhs => rw [hturn, ih]
      push_cast
      rw [add_mul, Complex.exp_add]
      ring
  refine ⟨fun s => ‖p s - v‖, φ, fun s => norm_pos_iff.mpr (hne s), fun s => by
    simp only [φ, Finset.sum_range_succ]; ring, fun s => ?_⟩
  have h := hpol s
  rw [Complex.exp_mul_I] at h
  have e : (⟨Real.cos (φ s), Real.sin (φ s)⟩ : ℂ) = Complex.cos ↑(φ s) + Complex.sin ↑(φ s) * I := by
    apply Complex.ext <;> simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [e, ← h]; ring

end QOU.Archimedean.IdealPoincareGlobalStep
