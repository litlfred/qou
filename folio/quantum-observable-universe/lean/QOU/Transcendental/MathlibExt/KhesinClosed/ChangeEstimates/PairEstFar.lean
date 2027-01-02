import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.PairEstNear

/-!
# Estimates under a change of charts: `pairEst_far`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 pairEst_far
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section compact

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W]

lemma pairEst_far {f : V → W} {x y : V} (hx : ContDiffAt ℝ 2 f x) (hy : ContDiffAt ℝ 2 f y)
    (hxy : x ≠ y) : ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, y), PairEst f C p.1 p.2 := by
  have hfx : ContinuousAt (fun p : V × V => f p.1) (x, y) :=
    ContinuousAt.comp (f := Prod.fst) hx.continuousAt continuousAt_fst
  have hfy : ContinuousAt (fun p : V × V => f p.2) (x, y) :=
    ContinuousAt.comp (f := Prod.snd) hy.continuousAt continuousAt_snd
  have dx : ContinuousAt (fun p : V × V => fderiv ℝ f p.1) (x, y) :=
    ContinuousAt.comp (f := Prod.fst) (hx.fderiv_right (m := 1) le_rfl).continuousAt
      continuousAt_fst
  have dy : ContinuousAt (fun p : V × V => fderiv ℝ f p.2) (x, y) :=
    ContinuousAt.comp (f := Prod.snd) (hy.fderiv_right (m := 1) le_rfl).continuousAt
      continuousAt_snd
  have hd : ContinuousAt (fun p : V × V => p.1 - p.2) (x, y) := by fun_prop
  have hn : ‖x - y‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hxy)
  have q : ∀ {g : V × V → ℝ}, ContinuousAt g (x, y) → ∃ C, 0 ≤ C ∧ ∀ᶠ p in 𝓝 (x, y), g p ≤ C :=
    fun {g} hg => ⟨|g (x, y)| + 1, by positivity,
      (hg.eventually_lt_const ((le_abs_self _).trans_lt (lt_add_one _))).mono fun _ h => h.le⟩
  obtain ⟨A, a0, q1⟩ := q ((hfx.sub hfy).norm.div hd.norm hn)
  obtain ⟨B, b0, q2⟩ := q dx.norm
  obtain ⟨C, c0, q3⟩ := q ((dx.sub dy).norm.div hd.norm hn)
  obtain ⟨D, d0, q4⟩ :=
    q (((hfx.sub hfy).sub (dx.clm_apply hd)).norm.div (hd.norm.pow 2) (pow_ne_zero 2 hn))
  refine ⟨A + B + C + D, ?_⟩
  filter_upwards [q1, q2, q3, q4, hd.norm.eventually_ne hn] with p h1 h2 h3 h4 h5
  have h6 : 0 < ‖p.1 - p.2‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm h5)
  simp only [Pi.div_apply, Pi.pow_apply] at h1 h3 h4
  rw [div_le_iff₀ h6] at h1 h3
  rw [div_le_iff₀ (pow_pos h6 2)] at h4
  exact ⟨h1.trans (mul_le_mul_of_nonneg_right (by linarith) h6.le), h2.trans (by linarith),
    h3.trans (mul_le_mul_of_nonneg_right (by linarith) h6.le),
    h4.trans (mul_le_mul_of_nonneg_right (by linarith) (pow_pos h6 2).le)⟩

end compact

end MathlibExt.KhesinClosed
