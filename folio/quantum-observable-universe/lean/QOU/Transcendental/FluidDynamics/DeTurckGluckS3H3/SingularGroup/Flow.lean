import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Differentiation along left translations on a locally compact group

`g a` are one-parameter subgroups of a group `G` with a left-invariant measure. `HasFlow g V V'` says that the continuous map `V` has the
continuous derivative `V' a` along the flow `x ↦ g a s * x`. For compactly supported `V` the integral of `V' a` is zero
(`integral_flow`), and `y ↦ ∫ k(x) V(y x) dx` can be differentiated under the integral when `k` is integrable on compact sets
(`hasDerivAt_conv`).

Archimedean step: T2 derivatives of integrals over a group

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

/-- One-parameter subgroups. -/
structure Flows (g : ι → ℝ → G) : Prop where
  add : ∀ a s t, g a (s + t) = g a s * g a t
  cont : ∀ a, Continuous (g a)

lemma Flows.zero {g : ι → ℝ → G} (hg : Flows g) (a : ι) : g a 0 = 1 := by
  have := hg.add a 0 0
  rwa [add_zero, left_eq_mul] at this

/-- `V` is continuous with the continuous derivative `V' a` along the flow of `g a`. -/
structure HasFlow (g : ι → ℝ → G) (V : G → E) (V' : ι → G → E) : Prop where
  cont : Continuous V
  cont' : ∀ a, Continuous (V' a)
  deriv : ∀ a x, HasDerivAt (fun s => V (g a s * x)) (V' a x) 0

variable {g : ι → ℝ → G} {V : G → E} {V' : ι → G → E}

lemma HasFlow.deriv_at (hg : Flows g) (h : HasFlow g V V') (a : ι) (x : G) (s : ℝ) :
    HasDerivAt (fun s => V (g a s * x)) (V' a (g a s * x)) s := by
  have h1 := h.deriv a (g a s * x)
  have h2 : HasDerivAt (fun r => V (g a (r - s) * (g a s * x))) (V' a (g a s * x)) s :=
    HasDerivAt.comp_sub_const (f := fun r => V (g a r * (g a s * x))) s s (by rwa [sub_self])
  refine h2.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
  simp only [← mul_assoc, ← hg.add, sub_add_cancel]

variable [IsTopologicalGroup G]

/-- The derivative vanishes off the support. -/
lemma HasFlow.support (h : HasFlow g V V') (hg : Flows g) (a : ι) : tsupport (V' a) ⊆ tsupport V := by
  refine closure_minimal (fun x hx => ?_) (isClosed_tsupport V)
  by_contra hn
  have h1 : ∀ᶠ s in 𝓝 (0 : ℝ), V (g a s * x) = 0 := by
    have hc : Tendsto (fun s => g a s * x) (𝓝 0) (𝓝 x) := by
      have := ((hg.cont a).mul (continuous_const (y := x))).tendsto 0
      simpa [hg.zero] using this
    filter_upwards [hc ((isClosed_tsupport V).isOpen_compl.mem_nhds hn)] with s hs
    exact image_eq_zero_of_notMem_tsupport hs
  exact hx ((h.deriv a x).unique ((hasDerivAt_const (0 : ℝ) (0 : E)).congr_of_eventuallyEq h1))

lemma HasFlow.hasCompactSupport (h : HasFlow g V V') (hg : Flows g) (hs : HasCompactSupport V) (a : ι) :
    HasCompactSupport (V' a) := hs.of_isClosed_subset (isClosed_tsupport _) (h.support hg a)

variable [T2Space G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] {μ : Measure G}

/-- **Differentiation under the integral**: `k` is integrable on compact sets and `V` has compact support. -/
theorem hasDerivAt_conv [IsFiniteMeasureOnCompacts μ] (hg : Flows g) (h : HasFlow g V V') (hs : HasCompactSupport V)
    {k : G → E →L[ℝ] F} (hk : LocallyIntegrable k μ) (a : ι) :
    HasDerivAt (fun s => ∫ x, k x (V (g a s * x)) ∂μ) (∫ x, k x (V' a x) ∂μ) 0 := by
  obtain ⟨C, hC⟩ := (h.hasCompactSupport hg hs a).exists_bound_of_continuous (h.cont' a)
  set K : Set G := (fun p : ℝ × G => (g a p.1)⁻¹ * p.2) '' (Icc (-1) 1 ×ˢ tsupport V) with hK
  have hKc : IsCompact K := (isCompact_Icc.prod hs).image
    ((((hg.cont a).comp continuous_fst).inv).mul continuous_snd)
  have hmem : ∀ s ∈ Icc (-1 : ℝ) 1, ∀ x, g a s * x ∈ tsupport V → x ∈ K := fun s hs' x hx =>
    ⟨(s, g a s * x), ⟨hs', hx⟩, by simp⟩
  have hkm : AEStronglyMeasurable k μ := hk.aestronglyMeasurable
  have hB : Integrable (K.indicator fun x => ‖k x‖ * C) μ :=
    IntegrableOn.integrable_indicator ((hk.integrableOn_isCompact hKc).norm.mul_const C) hKc.isClosed.measurableSet
  have hm : ∀ {W : G → E}, Continuous W → ∀ s, AEStronglyMeasurable (fun x => k x (W (g a s * x))) μ := fun hW s =>
    isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
      (hkm.prodMk (hW.comp (continuous_const.mul continuous_id)).aestronglyMeasurable)
  have h0 : Integrable (fun x => k x (V (g a 0 * x))) μ := by
    obtain ⟨C', hC'⟩ := hs.exists_bound_of_continuous h.cont
    refine Integrable.mono' (g := K.indicator fun x => ‖k x‖ * C')
      (IntegrableOn.integrable_indicator ((hk.integrableOn_isCompact hKc).norm.mul_const C') hKc.isClosed.measurableSet) (hm h.cont 0)
      (Eventually.of_forall fun x => ?_)
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      exact ((k x).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC' _) (norm_nonneg _))
    · rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport fun hx' => hx (hmem 0 (by simp) x hx')]; simp
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ) (F := fun s x => k x (V (g a s * x)))
    (F' := fun s x => k x (V' a (g a s * x))) (x₀ := (0 : ℝ)) (ε := 1) (bound := K.indicator fun x => ‖k x‖ * C)
    one_pos (Eventually.of_forall fun s => hm h.cont s) h0 (hm (h.cont' a) 0)
    (Eventually.of_forall fun x s hs' => ?_) hB
    (Eventually.of_forall fun x s _ => (k x).hasFDerivAt.comp_hasDerivAt s (h.deriv_at hg a x s))
  · simpa only [hg.zero, one_mul] using key.2
  · rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at hs'
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      exact ((k x).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC _) (norm_nonneg _))
    · beta_reduce; rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport fun hx' =>
        hx (hmem s ⟨hs'.1.le, hs'.2.le⟩ x (h.support hg a hx')), map_zero, norm_zero]

/-- **The integral of a derivative along the flow is zero.** -/
theorem integral_flow [LocallyCompactSpace G] [μ.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts μ] (hg : Flows g) (h : HasFlow g V V')
    (hs : HasCompactSupport V) (a : ι) : ∫ x, V' a x ∂μ = 0 := by
  have hc : LocallyIntegrable (fun _ : G => ContinuousLinearMap.id ℝ E) μ := continuous_const.locallyIntegrable
  have h1 := hasDerivAt_conv (μ := μ) hg h hs (k := fun _ => ContinuousLinearMap.id ℝ E) hc a
  simp only [ContinuousLinearMap.id_apply, integral_mul_left_eq_self] at h1
  exact h1.unique (hasDerivAt_const _ _)

end QOU.FluidDynamics.SingularGroup
