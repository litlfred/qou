import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.CurvePairCurveX
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.CurvePairCurveY
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs

/-!
# The degrees of the characteristic map along a continuous loop: `exists_near_htp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `exists_near_htp`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A loop close to `c` is homotopic to `c` in the complement, by a homotopy that rests where the two loops agree. -/
lemma exists_near_htp {X Y c : ℝ → S3} (h : CurvePair X Y) (hc : PerCurve c) (o : ∀ s, c s ∈ Off X Y) :
    ∃ ε > 0, ∀ c' : ℝ → S3, PerCurve c' → (∀ s, ‖(c' s).v - (c s).v‖ ≤ ε) →
      ∃ C : ℝ × ℝ → S3, Continuous C ∧ (∀ τ s, C (τ, s + 1) = C (τ, s)) ∧ (∀ q, C q ∈ Off X Y) ∧ (∀ s, C (0, s) = c s) ∧ (∀ s, C (1, s) = c' s) ∧
        ∀ s, c' s = c s → ∀ τ, C (τ, s) = c s := by
  have dist : ∀ {X : ℝ → S3}, PerCurve X → (∀ s t, X s ≠ c t) → ∃ δ > 0, ∀ s t, δ ≤ ‖(X s).v - (c t).v‖ := fun {X} hX hne => by
    have cX := isEmbedding_v.continuous.comp hX.cont
    have cc := isEmbedding_v.continuous.comp hc.cont
    obtain ⟨q, hq, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn (s := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ⟨(0, 0), by simp⟩
      (f := fun q => ‖(X q.1).v - (c q.2).v‖) ((cX.comp continuous_fst).sub (cc.comp continuous_snd)).norm.continuousOn
    refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 fun e => hne q.1 q.2 (S3.ext e)), fun s t => ?_⟩
    have fr : ∀ {c : ℝ → S3}, (∀ s, c (s + 1) = c s) → ∀ s, c s = c (Int.fract s) := fun {c} hp s => by
      have : Function.Periodic c 1 := hp
      rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm
    rw [fr hX.per s, fr hc.per t]
    exact hm (a := (Int.fract s, Int.fract t)) ⟨⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, Int.fract_nonneg _, (Int.fract_lt_one _).le⟩
  obtain ⟨δ, hδ, h1⟩ := dist h.curveX fun s t => (o t).1 s
  obtain ⟨δ', hδ', h2⟩ := dist h.curveY fun s t => (o t).2 s
  let ε := min (1 / 4) (min (δ / 4) (δ' / 4))
  have hε : 0 < ε := by positivity
  refine ⟨ε, hε, fun c' hc' hn => ?_⟩
  let A : ℝ × ℝ → ℍ[ℝ] := fun q => qF (c q.2).v + cla q.1 • qF ((c' q.2).v - (c q.2).v)
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have c1 : Continuous fun q : ℝ × ℝ => (c q.2).v := (isEmbedding_v.continuous.comp hc.cont).comp continuous_snd
  have c2 : Continuous fun q : ℝ × ℝ => (c' q.2).v := (isEmbedding_v.continuous.comp hc'.cont).comp continuous_snd
  have cA : Continuous A := (qF.continuous.comp c1).add ((cc.comp continuous_fst).smul (qF.continuous.comp (c2.sub c1)))
  have hA : ∀ q, ‖A q - qF (c q.2).v‖ ≤ ε := fun q => by
    simp only [A]
    rw [add_sub_cancel_left, norm_smul, norm_qF, Real.norm_of_nonneg (cla_mem _).1]
    exact (mul_le_of_le_one_left (norm_nonneg _) (cla_mem _).2).trans (hn _)
  have n1 : ∀ s, ‖qF (c s).v‖ = 1 := fun s => by rw [norm_qF, (c s).norm_v]
  have A0 : ∀ q, A q ≠ 0 := fun q e => by
    have := hA q
    rw [e, zero_sub, norm_neg, n1] at this
    have : ε ≤ 1 / 4 := min_le_left _ _
    linarith
  let C : ℝ × ℝ → S3 := fun q => ptS (nrmQ (A q)) (norm_nrmQ (A0 q))
  have hC : ∀ q, ‖(C q).v - (c q.2).v‖ ≤ 2 * ε := fun q => by
    rw [← norm_qF, map_sub, qF_ptS]
    exact (norm_nrmQ_sub_le (A0 q) (n1 _)).trans (mul_le_mul_of_nonneg_left (hA q) zero_le_two)
  refine ⟨C, isEmbedding_v.continuous_iff.2 ?_, fun τ s => ?_, fun q => ⟨fun s e => ?_, fun s e => ?_⟩, fun s => ?_, fun s => ?_, fun s e τ => ?_⟩
  · have : Continuous fun q => nrmQ (A q) := continuous_iff_continuousAt.2 fun q =>
      ContinuousAt.comp (f := A) (contDiffAt_nrmQ (A0 q)).continuousAt cA.continuousAt
    exact coL.continuous.comp this
  · simp only [C, A, hc.per, hc'.per]
  · have a := h1 s q.2
    have b := hC q
    rw [e] at a
    have : ε ≤ δ / 4 := (min_le_right _ _).trans (min_le_left _ _)
    linarith
  · have a := h2 s q.2
    have b := hC q
    rw [e] at a
    have : ε ≤ δ' / 4 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  · have : nrmQ (A (0, s)) = qF (c s).v := by
      simp only [A, show cla (0 : ℝ) = 0 by simp [cla], zero_smul, add_zero]
      rw [nrmQ, n1, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this
  · have : nrmQ (A (1, s)) = qF (c' s).v := by
      simp only [A, show cla (1 : ℝ) = 1 by simp [cla], one_smul, ← map_add, add_sub_cancel]
      rw [nrmQ, norm_qF, (c' s).norm_v, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this
  · have : nrmQ (A (τ, s)) = qF (c s).v := by
      simp only [A, e, sub_self, map_zero, smul_zero, add_zero]
      rw [nrmQ, n1, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this

end QOU.TripleLinking
