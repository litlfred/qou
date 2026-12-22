import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# Smoothness of integrals over a compact interval that depend on a parameter

Let `f(x, t)` be of class `C^n` on an open set `W` that contains `U × [0, 1]`, where `U` is an open
subset of any real normed space, with values in any real normed space.  Then `x ↦ ∫₀¹ f(x, t) dt`
is of class `C^n` on `U`, and its derivative is the integral of the derivative in `x`.

Archimedean step: T3 `hasFDerivAt_integral_unitInterval`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

section Bound

variable {E : Type*} [PseudoMetricSpace E] {V : Type*} [SeminormedAddCommGroup V]

/-- A function continuous on a neighbourhood of `{x} × [0, 1]` is bounded near it. -/
theorem exists_ball_bound {W : Set (E × ℝ)} (hW : IsOpen W) {g : E × ℝ → V}
    (hg : ContinuousOn g W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    ∃ ε > 0, ∃ C, ∀ y ∈ ball x ε, ∀ t ∈ Icc (0 : ℝ) 1, (y, t) ∈ W ∧ ‖g (y, t)‖ ≤ C := by
  have hK : IsCompact (({x} : Set E) ×ˢ Icc (0 : ℝ) 1) := isCompact_singleton.prod isCompact_Icc
  have hKW : ({x} : Set E) ×ˢ Icc (0 : ℝ) 1 ⊆ W := by
    rintro ⟨y, t⟩ ⟨rfl, ht⟩
    exact hx t ht
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (hg.mono hKW)
  have hO : IsOpen (W ∩ (fun p => ‖g p‖) ⁻¹' Iio (C + 1)) :=
    hg.norm.isOpen_inter_preimage hW isOpen_Iio
  obtain ⟨u, w, hu, -, hxu, htw, huw⟩ := generalized_tube_lemma isCompact_singleton
    (isCompact_Icc (a := (0 : ℝ)) (b := 1)) hO
    (fun p hp => ⟨hKW hp, lt_of_le_of_lt (hC p hp) (lt_add_one C)⟩)
  obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 hu x (hxu rfl)
  refine ⟨ε, hε, C + 1, fun y hy t ht => ?_⟩
  have h := huw (mk_mem_prod (hεu hy) (htw ht))
  exact ⟨h.1, h.2.le⟩

theorem uIoc_subset_Icc : Ι (0 : ℝ) 1 ⊆ Icc 0 1 := by
  rw [uIoc_of_le zero_le_one]
  exact Ioc_subset_Icc_self

end Bound

theorem aestronglyMeasurable_uIoc {V : Type*} [NormedAddCommGroup V] {g : ℝ → V}
    (hg : ContinuousOn g (Icc 0 1)) :
    AEStronglyMeasurable g (volume.restrict (Ι (0 : ℝ) 1)) :=
  (hg.aestronglyMeasurable_of_isCompact isCompact_Icc measurableSet_Icc).mono_measure
    (Measure.restrict_mono uIoc_subset_Icc le_rfl)

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Derivative

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The derivative of `f(x, t)` in the variable `x`. -/
noncomputable def fderivFst (f : E × ℝ → V) (p : E × ℝ) : E →L[ℝ] V :=
  (fderiv ℝ f p).comp (ContinuousLinearMap.inl ℝ E ℝ)

omit [NormedSpace ℝ E] [NormedSpace ℝ V] in
theorem continuousOn_slice {W : Set (E × ℝ)} {g : E × ℝ → V} (hg : ContinuousOn g W) {x : E}
    (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) : ContinuousOn (fun t => g (x, t)) (Icc 0 1) :=
  hg.comp (Continuous.prodMk_right x).continuousOn hx

theorem hasFDerivAt_slice {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ 1 f W) {x : E} {t : ℝ} (hx : (x, t) ∈ W) :
    HasFDerivAt (fun y => f (y, t)) (fderivFst f (x, t)) x := by
  have h : HasFDerivAt f (fderiv ℝ f (x, t)) (x, t) :=
    ((hf.differentiableOn le_rfl).differentiableAt (hW.mem_nhds hx)).hasFDerivAt
  exact h.comp x (hasFDerivAt_prodMk_left x t)

/-- Differentiation under the integral sign over `[0, 1]`, for a `C¹` integrand. -/
theorem hasFDerivAt_integral_unitInterval {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ 1 f W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    HasFDerivAt (fun y => ∫ t in (0 : ℝ)..1, f (y, t))
      (∫ t in (0 : ℝ)..1, fderivFst f (x, t)) x := by
  have hf' : ContinuousOn (fderivFst f) W :=
    (hf.continuousOn_fderiv_of_isOpen hW le_rfl).clm_comp continuousOn_const
  obtain ⟨ε, hε, C, hC⟩ := exists_ball_bound hW hf' hx
  refine intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ)
    (F := fun y t => f (y, t)) (F' := fun y t => fderivFst f (y, t)) (bound := fun _ => C) hε
    ?_ ?_ ?_ ?_ intervalIntegrable_const ?_
  · filter_upwards [ball_mem_nhds x hε] with y hy
    exact aestronglyMeasurable_uIoc (continuousOn_slice hf.continuousOn fun t ht => (hC y hy t ht).1)
  · refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact continuousOn_slice hf.continuousOn hx
  · exact aestronglyMeasurable_uIoc (continuousOn_slice hf' hx)
  · exact Eventually.of_forall fun t ht y hy => (hC y hy t (uIoc_subset_Icc ht)).2
  · exact Eventually.of_forall fun t ht y hy =>
      hasFDerivAt_slice hW hf (hC y hy t (uIoc_subset_Icc ht)).1

theorem contDiffOn_fderivFst {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V} {n : ℕ}
    (hf : ContDiffOn ℝ (n + 1) f W) : ContDiffOn ℝ n (fderivFst f) W :=
  (hf.fderiv_of_isOpen hW le_rfl).clm_comp contDiffOn_const

end Derivative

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
      exact Eventually.of_forall fun t ht => (hC y hy t (uIoc_subset_Icc ht)).2
    · refine Eventually.of_forall fun t ht => ?_
      have h : ContinuousAt (fun y : E => (y, t)) x := (Continuous.prodMk_left t).continuousAt
      exact ContinuousAt.comp (f := fun y : E => (y, t))
        (hc.continuousAt (hW.mem_nhds (hUW x hx t (uIoc_subset_Icc ht)))) h
  | succ n ih =>
    intro V _ _ f hf
    have h1 : ContDiffOn ℝ 1 f W := hf.of_le (by exact_mod_cast Nat.le_add_left 1 n)
    have hd (x : E) (hx : x ∈ U) := hasFDerivAt_integral_unitInterval hW h1 (hUW x hx)
    refine (contDiffOn_succ_iff_hasFDerivWithinAt_of_uniqueDiffOn (n := n) hU.uniqueDiffOn).2
      ⟨by simp, _, ih (contDiffOn_fderivFst hW hf), fun x hx => (hd x hx).hasFDerivWithinAt⟩

/-- An integral over `[0, 1]` of a `C^n` function of `(x, t)` is a `C^n` function of `x`. -/
theorem contDiffOn_integral_unitInterval {V : Type v} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {W : Set (E × ℝ)} (hW : IsOpen W) {U : Set E} (hU : IsOpen U)
    (hUW : ∀ x ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) {n : ℕ∞} {f : E × ℝ → V}
    (hf : ContDiffOn ℝ n f W) :
    ContDiffOn ℝ n (fun x => ∫ t in (0 : ℝ)..1, f (x, t)) U := by
  refine contDiffOn_iff_forall_nat_le.2 fun m hm => ?_
  let e : ULift.{u} V ≃L[ℝ] V := ContinuousLinearEquiv.ulift
  have h := contDiffOn_integral_aux.{u, v} hW hU hUW m (f := fun p => e.symm (f p))
    (e.symm.contDiff.comp_contDiffOn (hf.of_le (by exact_mod_cast hm)))
  refine (e.contDiff.comp_contDiffOn h).congr fun x _ => ?_
  simp only [Function.comp_apply, intervalIntegral.integral_of_le zero_le_one]
  rw [e.symm.integral_comp_comm, e.apply_symm_apply]

end MathlibExt
