import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarExp

/-!
# The winding number on a disc with finitely many punctures: `isVar_dir`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 isVar_dir
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The direction from an inner point winds once along the unit circle. -/
lemma isVar_dir {z : ℂ} (hz : ‖z‖ < 1) : IsVar (fun s => dir z (ring 0 1 s)) 0 1 (2 * π) := by
  have hne : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s, ring 0 1 s ≠ (τ : ℂ) * z := fun τ hτ s h => by
    have h1 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero, h, norm_mul, Complex.norm_real, Real.norm_of_nonneg hτ.1] at h1
    nlinarith [norm_nonneg z, hτ.2]
  have hc : ContinuousOn (fun p : ℝ × ℝ => dir ((p.1 : ℂ) * z) (ring 0 1 p.2))
      (Icc 0 1 ×ˢ Icc 0 1) := by
    refine continuousOn_dir.comp (f := fun p : ℝ × ℝ => ((p.1 : ℂ) * z, ring 0 1 p.2)) ?_
      fun p hp => hne p.1 hp.1 p.2
    exact (((Complex.continuous_ofReal.comp continuous_fst).mul continuous_const).prodMk
      ((continuous_ring 0).comp (f := fun p : ℝ × ℝ => ((1 : ℝ), p.2)) (by fun_prop))).continuousOn
  obtain ⟨w, hw⟩ := exists_isVar zero_le_one (hc.comp (f := fun s : ℝ => ((1 : ℝ), s))
    (by fun_prop) fun s hs => ⟨⟨zero_le_one, le_rfl⟩, hs⟩)
  have h0 : IsVar (fun s => dir (((0 : ℝ) : ℂ) * z) (ring 0 1 s)) 0 1 (2 * π) :=
    isVar_exp.congr fun s _ => by
      have := dir_add (z := 0) one_pos (Circle.exp (2 * π * s))
      rw [Complex.ofReal_zero, zero_mul]
      exact this
  have h1 := h0.deform zero_le_one
    (H := fun τ s => dir ((τ : ℂ) * z) (ring 0 1 s)) hc (fun τ _ => by
      beta_reduce; rw [ring_one]) hw
  have h2 := hw.congr (g := fun s => dir z (ring 0 1 s)) fun s _ => by simp
  rwa [← h1] at h2

end MathlibExt.KhesinClosed
