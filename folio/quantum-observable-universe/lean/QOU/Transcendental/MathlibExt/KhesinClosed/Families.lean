import QOU.Transcendental.MathlibExt.KhesinClosed.Families.IsCurveContMDiff

/-!
# Families of curves that start at the points of the manifold

`Fam I ν m a`: the curves `a p x`, for `x` in `M` and a parameter `p`, have uniformly bounded
speeds, are uniformly equicontinuous, and are spread out except near the point `m`: at each time
either all the curves are near `m`, or the image of the measure is at most a constant times the
measure. Almost all of them miss a given curve that does not pass through `m`. Joined curves,
reversed curves and curves that start at the image under a flow are again such families. The orbits
of a flow are an example, for every `m`.

Archimedean step: T1 fam_orbit continuous function on a compact set is uniformly continuous
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}
variable [IsManifold I ∞ M]
variable [BorelSpace M] [CompactSpace M] {μ : ThreeForm I M}

/-- **The orbits of a flow**, for times at most one. -/
theorem fam_orbit {ξ : Field I M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (m : M) :
    Fam I ν m fun (p : Icc (0 : ℝ) 1) x t => g (p * t) x := by
  have hc := continuous_flow_manifold h hν hg
  have hsm : ∀ x, ContMDiff 𝓘(ℝ, ℝ) I 1 fun t => g t x := fun x =>
    (isCurve_flow hg x).contMDiff h.smooth h.interior
  refine ⟨fun p x => ⟨∅, fun s t _ _ _ _ => ?_⟩, fun p t _ => ?_, fun U _ => ?_, fun p e he _ => ?_,
    fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · have h1 : ContDiff ℝ 1 fun t : ℝ => (p : ℝ) * t := by fun_prop
    exact ((hsm x).comp h1.contMDiff).contMDiffOn
  · exact (hc.comp (Continuous.prodMk_right _)).measurable
  · refine ⟨1, by simp, fun p t _ => Or.inr fun A hA => ?_⟩
    rw [one_mul]
    exact ((flow_pres h hν hg _).measure_preimage hA.nullMeasurableSet).le
  · filter_upwards [measure_eq_zero_iff_ae_notMem.1 (orbit_meets_null h hν hg he)] with x hx s _ t
      ht
      h2 using hx ⟨_, t, ht, h2⟩
  · obtain ⟨C, hC, h1⟩ := hℓ.field h.interior h.smooth
    refine ⟨C, hC, fun p x => Eventually.of_forall fun t _ => ?_⟩
    have h2 : (fun t => g ((p : ℝ) * t) x) = fun t => (fun t => g t x) ((p : ℝ) * t + 0) := by
      funext t; rw [add_zero]
    have h3 := (hg.deriv x (p * t + 0))
    have h4 : vel (I := I) (fun t => g ((p : ℝ) * t) x) t =
        (p : ℝ) • (ξ (g ((p : ℝ) * t + 0) x) : KhesinCorrected.E3) := by
      rw [h2]
      refine (vel_comp_affine (c := fun t => g t x) h3.mdifferentiableAt).trans ?_
      congr 1
      unfold vel
      rw [h3.mfderiv]
      change (1 : ℝ) • (ξ (g ((p : ℝ) * t + 0) x) : KhesinCorrected.E3) = _
      rw [one_smul]
    rw [h4]
    refine (le_of_eq (hℓ.smul (g ((p : ℝ) * t) x) (p : ℝ) (ξ (g ((p : ℝ) * t + 0) x) :
      KhesinCorrected.E3))).trans ?_
    rw [add_zero, abs_of_nonneg p.2.1]
    exact (mul_le_of_le_one_left (hℓ.nonneg _ _) p.2.2).trans (h1 _)
  · have h1 : UniformContinuousOn (fun q : ℝ × M => g q.1 q.2) (Icc 0 1 ×ˢ univ) :=
      (isCompact_Icc.prod isCompact_univ).uniformContinuousOn_of_continuous hc.continuousOn
    obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 ε hε
    refine ⟨δ, hδ, fun p x s hs t ht hd => h2 (p * s, x) ⟨?_, trivial⟩ (p * t, x) ⟨?_, trivial⟩ ?_⟩
    · exact ⟨mul_nonneg p.2.1 hs.1, mul_le_one₀ p.2.2 hs.1 hs.2⟩
    · exact ⟨mul_nonneg p.2.1 ht.1, mul_le_one₀ p.2.2 ht.1 ht.2⟩
    · rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, ← mul_sub, abs_mul,
        abs_of_nonneg p.2.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) p.2.2).trans_lt hd

end

end MathlibExt.KhesinClosed
