import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumHornDeriv

/-!
# `ClausenHorn`, step 14 of 19: `Cl_2_eq_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 Cl_2_eq_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- Horn identity for the corpus `Cl_2`, in `m`-indexed form. -/
lemma Cl_2_eq_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    ClausenFunctionMathlibFiller.Cl_2 θ = θ - θ * Real.log θ + ∑' m, hornTerm m θ := by
  set ρ := (θ + 2 * π) / 2 with hρdef
  have hρ0 : 0 < ρ := by rw [hρdef]; linarith
  have hρ : ρ < 2 * π := by rw [hρdef]; linarith
  have hθρ : θ < ρ := by rw [hρdef]; linarith
  set Fn : ℝ → ℝ := fun y =>
    ClausenFunctionMathlibFiller.Cl_2 y - (y - y * Real.log y + ∑' m, hornTerm m y) with hFn
  have hFd : ∀ y ∈ Ioo 0 θ, HasDerivAt Fn 0 y := by
    intro y hy
    have hy0 : 0 < y := hy.1
    have hy2 : y < 2 * π := by linarith [hy.2]
    have hC := QOU.Knot.hasDerivAt_Cl_2_series hy0 hy2
    have hR := ((hasDerivAt_id' y).sub (Real.hasDerivAt_mul_log hy0.ne')).add
      (hasDerivAt_tsum_hornTerm hρ0 hρ ⟨by linarith, by linarith [hy.2]⟩)
    have key := hC.sub hR
    rw [(hasSum_hornDeriv hy0 hy2).tsum_eq] at key
    have hs : 0 < Real.sin (y / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    have hsplit : 2 * Real.sin (y / 2) = y * (Real.sin (y / 2) / (y / 2)) := by
      field_simp
    rw [hsplit, Real.log_mul hy0.ne' (by positivity)] at key
    convert key using 1
    ring
  have hcont : ContinuousOn Fn (Icc 0 θ) := by
    refine QOU.Knot.continuous_Cl_2.continuousOn.sub ?_
    refine ((continuous_id.sub Real.continuous_mul_log).continuousOn).add ?_
    intro y hy
    exact (hasDerivAt_tsum_hornTerm hρ0 hρ
      ⟨by linarith [hy.1], by linarith [hy.2]⟩).continuousAt.continuousWithinAt
  obtain ⟨c, _, hcd⟩ := exists_hasDerivAt_eq_slope Fn (fun _ => 0) h0 hcont hFd
  have hF0 : Fn 0 = 0 := by simp [hFn, hornTerm_zero]
  rw [hF0, sub_zero, sub_zero, eq_comm, div_eq_zero_iff] at hcd
  rcases hcd with h | h
  · simp only [hFn] at h
    linarith
  · linarith

end Polylog.ClausenHorn
