import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.MeasurableQuad

/-!
# The loops of a closed orbit as families: `isPathSystem_midPath`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 isPathSystem_midPath
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

section families

variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
include hk hρ

omit [CompactSpace M] in
include hI in
/-- **The paths through a middle point form a path system.** -/
theorem isPathSystem_midPath (A B : R3) :
    IsPathSystem I (midPath k ρ A B) := by
  refine ⟨isPath_midPath hk hρ A B, fun G hG => ?_, ?_⟩
  · have hℓ := isGauge_len hI hG
    obtain ⟨C, hC, h1⟩ := (hρ.fam (k.symm 0)).speed _ hℓ
    obtain ⟨D, hD, h2⟩ := speed_cseg hℓ hk (bd A B 0)
    have h3 : ∀ x' x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → len G (midPath k ρ A B x' x t)
        (vel (midPath k ρ A B x' x) t) ≤ 2 * (C + 2 * (2 * (D + D) + C)) := fun x' x => by
      have j1 : brk k ρ A B x' x 1 = rev 1 (ρ x) 0 := by
        rw [brk_one, hρ.symm_tip, rev, sub_zero]
      have b1 := piecewise_brk (ρ := ρ) hk A B x' x
      have b2 := piecewiseC1_rev (hρ.piecewise x)
      refine speed_jn hℓ (hρ.piecewise x') (piecewiseC1_jn b1 b2 j1) hC (by positivity) (h1 () x')
        (speed_jn hℓ b1 b2 (by positivity) hC (speed_jn hℓ (piecewiseC1_cseg hk _ _)
          (piecewiseC1_cseg hk _ _) hD hD ?_ ?_) (speed_rev hℓ (hρ.piecewise x) (h1 () x)))
      · exact Eventually.of_forall (h2 _ _ (nrm_tip hρ A B 0 x') (nrm_mid hρ A B 0 x))
      · exact Eventually.of_forall (h2 _ _ (nrm_mid hρ A B 0 x) (nrm_tip hρ A B 0 x))
    refine ⟨ENNReal.ofReal (2 * (C + 2 * (2 * (D + D) + C))), ENNReal.ofReal_ne_top,
      fun x' x => ?_⟩
    unfold curveLength
    refine (lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)).trans_eq (?_ :
      ∫⁻ _ in Icc (0 : ℝ) 1, ENNReal.ofReal (2 * (C + 2 * (2 * (D + D) + C))) = _)
    · filter_upwards [h3 x' x] with t h ht using ENNReal.ofReal_le_ofReal (h ht)
    · simp
  · have t1 : Measurable fun z : (M × M) × ℝ => tip k ρ z.1.1 :=
      hρ.tip_meas.comp measurable_fst.fst
    have t2 : Measurable fun z : (M × M) × ℝ => tip k ρ z.1.2 :=
      hρ.tip_meas.comp measurable_fst.snd
    have t3 := measurable_mid t2 A B
    refine measurable_jn' (f := fun r : M × M => ρ r.1) (f' := fun r : M × M =>
      jn (brk k ρ A B r.1 r.2) (rev 1 (ρ r.2)))
      (hρ.joint.comp (measurable_fst.fst.prodMk measurable_snd)) ?_
    refine measurable_jn' (f := fun r : M × M => brk k ρ A B r.1 r.2) (f' := fun r : M × M =>
      rev 1 (ρ r.2)) ?_ (hρ.joint.comp (measurable_fst.snd.prodMk (measurable_const.sub
        measurable_snd)))
    exact measurable_jn' (f := fun r : M × M => cseg k (tip k ρ r.1) (mid A B (tip k ρ r.2)))
      (f' := fun r : M × M => cseg k (mid A B (tip k ρ r.2)) (tip k ρ r.2))
      (measurable_cseg hk t1 t3 measurable_snd) (measurable_cseg hk t3 t2 measurable_snd)

end families

end

end MathlibExt.KhesinClosed
