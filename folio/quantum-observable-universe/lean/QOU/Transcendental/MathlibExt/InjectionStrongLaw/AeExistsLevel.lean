import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncError
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MaximalInequality
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.TendstoIntegralTruncError

/-!
# Sums over injections: the strong law

Archimedean step: T3 `ae_exists_level`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- **The tail is small for all `N` at once**, almost surely, once the level is large. -/
theorem ae_exists_level (hf : ∀ e b, Measurable (f e b)) (hi : ∀ e b, Integrable (f e b) ν) {δ : ℝ}
    (hδ : 0 < δ) : ∀ᵐ y ∂(arrayLaw ν), ∃ K : ℕ, ∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν) ≤ δ ∧
      ∀ N, (injections I N).card ≠ 0 → ∑ g ∈ injections I N, truncError f K (fun e => y (edgeLabel g e)) < δ * (injections I N).card := by
  have hlim := tendsto_integral_truncError hf hi
  let G : ℕ → (Edge I → ℝ) → ENNReal := fun K z => ENNReal.ofReal (truncError f K z)
  have hG (K : ℕ) : Measurable (G K) := (measurable_truncError hf K).ennreal_ofReal
  let A : ℕ → ℕ → Set (OffDiagPair → ℝ) := fun K M =>
    {y | ∃ N ≤ M, (injections I N).card ≠ 0 ∧ ENNReal.ofReal δ * (injections I N).card ≤ injSum (G K) N y}
  have hAm (K : ℕ) : Monotone (A K) := fun M M' h y ⟨N, h1, h2⟩ => ⟨N, h1.trans h, h2⟩
  have hδ0 : ENNReal.ofReal δ ≠ 0 := (ENNReal.ofReal_pos.2 hδ).ne'
  have hA (K : ℕ) : arrayLaw ν (⋃ M, A K M)
      ≤ ENNReal.ofReal ((∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν)) / δ) := by
    rw [(hAm K).measure_iUnion]
    refine iSup_le fun M => ?_
    have h1 := maximal_inequality ν (hG K) (ENNReal.ofReal δ) M
    rw [← ofReal_integral_eq_lintegral_ofReal (integrable_truncError hf hi K)
      (Eventually.of_forall fun z => truncError_nonneg _ _)] at h1
    rw [ENNReal.ofReal_div_of_pos hδ, ENNReal.le_div_iff_mul_le (Or.inl hδ0)
      (Or.inl ENNReal.ofReal_ne_top), mul_comm]
    exact h1
  let B : Set (OffDiagPair → ℝ) := {y | ∀ K : ℕ, ∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν) ≤ δ →
    y ∈ ⋃ M, A K M}
  have hB : arrayLaw ν B = 0 := by
    have hl : Tendsto (fun K => ENNReal.ofReal
        ((∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν)) / δ)) atTop (𝓝 0) := by
      have := ENNReal.tendsto_ofReal (hlim.div_const δ)
      rwa [zero_div, ENNReal.ofReal_zero] at this
    refine le_antisymm (ge_of_tendsto hl ?_) (zero_le _)
    filter_upwards [hlim.eventually (eventually_le_nhds hδ)] with K hK
    exact (measure_mono (fun y (hy : y ∈ B) => (show ∀ K : ℕ, ∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν) ≤ δ →
      y ∈ ⋃ M, A K M from hy) K hK)).trans (hA K)
  have hB' : ∀ᵐ y ∂(arrayLaw ν), y ∉ B := measure_eq_zero_iff_ae_notMem.1 hB
  filter_upwards [hB'] with y hy
  simp only [B, Set.mem_setOf_eq, not_forall] at hy
  obtain ⟨K, hK, hy⟩ := hy
  refine ⟨K, hK, fun N hN => ?_⟩
  by_contra hcon
  refine hy (Set.mem_iUnion.2 ⟨N, N, le_rfl, hN, ?_⟩)
  have h2 : injSum (G K) N y = ENNReal.ofReal (∑ g ∈ injections I N, truncError f K fun e => y (edgeLabel g e)) :=
    (ENNReal.ofReal_sum_of_nonneg fun g _ => truncError_nonneg _ _).symm
  rw [h2, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul hδ.le]
  exact ENNReal.ofReal_le_ofReal (not_lt.1 hcon)

end InjectionStrongLaw
