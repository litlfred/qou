import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.ContDiffOnFderivFst

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 7 of 8: `contDiffOn_integral_aux`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `contDiffOn_integral_aux`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem contDiffOn_integral_aux {W : Set (E × ℝ)} (hW : IsOpen W) {U : Set E} (hU : IsOpen U)
    (hUW : ∀ x ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) (n : ℕ) :
    ∀ {V : Type max u v} [NormedAddCommGroup V] [NormedSpace ℝ V] {f : E × ℝ → V},
      ContDiffOn ℝ n f W → ContDiffOn ℝ n (fun x => ∫ t in (0 : ℝ)..1, f (x, t)) U := by
  induction n with
  | zero =>
    intro V _ _ f hf
    refine contDiffOn_zero.2 fun x hx => ContinuousAt.continuousWithinAt ?_
    have hc := contDiffOn_zero.1 hf
    obtain ⟨ε, hε, C, hC⟩ := exists_ball_bound hW hc (hUW x hx)
    refine intervalIntegral.continuousAt_of_dominated_interval (bound := fun _ => C) ?_ ?_
      intervalIntegrable_const ?_
    · filter_upwards [ball_mem_nhds x hε] with y hy
      exact aestronglyMeasurable_uIoc (continuousOn_slice hc fun t ht => (hC y hy t ht).1)
    · filter_upwards [ball_mem_nhds x hε] with y hy
      exact Eventually.of_forall fun t ht => (hC y hy t (uIoc_subset_Icc_of_le zero_le_one ht)).2
    · refine Eventually.of_forall fun t ht => ?_
      have h : ContinuousAt (fun y : E => (y, t)) x := (Continuous.prodMk_left t).continuousAt
      exact ContinuousAt.comp (f := fun y : E => (y, t))
        (hc.continuousAt (hW.mem_nhds (hUW x hx t (uIoc_subset_Icc_of_le zero_le_one ht)))) h
  | succ n ih =>
    intro V _ _ f hf
    have h1 : ContDiffOn ℝ 1 f W := hf.of_le (by exact_mod_cast Nat.le_add_left 1 n)
    have hd (x : E) (hx : x ∈ U) := hasFDerivAt_integral_unitInterval hW h1 (hUW x hx)
    refine (contDiffOn_succ_iff_hasFDerivWithinAt_of_uniqueDiffOn (n := n) hU.uniqueDiffOn).2
      ⟨by simp, _, ih (contDiffOn_fderivFst hW hf), fun x hx => (hd x hx).hasFDerivWithinAt⟩

end MathlibExt
