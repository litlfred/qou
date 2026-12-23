import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.AeTendstoZeroOfSq
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralSqLe

/-!
# Sums over injections: the strong law

Archimedean step: T3 `bounded_tendsto`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- **Almost-sure limit for bounded centred terms.** -/
theorem bounded_tendsto {B : ℝ} {F : (I ↪ ℕ) → (Edge I → ℝ) → ℝ} (hF : ∀ g, Measurable (F g))
    (hB : ∀ g z, |F g z| ≤ B) (h0 : ∀ g, ∫ z, F g z ∂(Measure.pi fun _ : Edge I => ν) = 0) :
    ∀ᵐ y ∂(arrayLaw ν), Tendsto (fun N : ℕ =>
      (∑ g ∈ injections I N, F g fun e => y (edgeLabel g e)) / (N : ℝ) ^ Fintype.card I) atTop (𝓝 0) := by
  set n := Fintype.card I
  let f : ℕ → (OffDiagPair → ℝ) → ℝ := fun N y =>
    (∑ g ∈ injections I (N + 1), F g fun e => y (edgeLabel g e)) / ((N + 1 : ℕ) : ℝ) ^ n
  have hms (N : ℕ) : Measurable fun y : OffDiagPair → ℝ => ∑ g ∈ injections I N, F g fun e => y (edgeLabel g e) :=
    Finset.measurable_sum _ fun g _ => (hF g).comp (measurable_eval_edges g)
  have hm (N : ℕ) : Measurable (f N) := (hms (N + 1)).div_const _
  have hbd (N : ℕ) (y : OffDiagPair → ℝ) : ‖f N y ^ 2‖ ≤ ((injections I (N + 1)).card * B / ((N + 1 : ℕ) : ℝ) ^ n) ^ 2 := by
    rw [norm_pow]
    refine pow_le_pow_left₀ (norm_nonneg _) ?_ 2
    have hp : (0 : ℝ) < ((N + 1 : ℕ) : ℝ) ^ n := by positivity
    rw [Real.norm_eq_abs, abs_div, abs_of_pos hp]
    refine div_le_div_of_nonneg_right ?_ hp.le
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [← nsmul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ fun g _ => hB _ _
  have hi (N : ℕ) : Integrable (fun y => f N y ^ 2) (arrayLaw ν) :=
    Integrable.of_bound ((hm N).pow_const 2).aestronglyMeasurable _ (Eventually.of_forall (hbd N))
  have hkey := ae_tendsto_zero_of_sq hm hi (C := 2 * Fintype.card (Edge I) ^ 2 * B ^ 2) fun N => ?_
  · filter_upwards [hkey] with y hy
    exact (tendsto_add_atTop_iff_nat 1).1 hy
  · have h1 := integral_sq_le hF hB h0 (N + 1)
    have h2 : (((N + 1 : ℕ) : ℝ)) ^ 2 * (sharedPairs I (N + 1)).card
        ≤ 2 * Fintype.card (Edge I) ^ 2 * (((N + 1 : ℕ) : ℝ) ^ n * ((N + 1 : ℕ) : ℝ) ^ n) := by
      exact_mod_cast card_sharedPairs (I := I) (N + 1)
    have hp : (0 : ℝ) < ((N + 1 : ℕ) : ℝ) ^ n := by positivity
    have hp' : (0 : ℝ) < ((N + 1 : ℕ) : ℝ) ^ 2 := by positivity
    simp only [f, div_pow]
    rw [integral_div]
    have h3 : ((sharedPairs I (N + 1)).card : ℝ) * B ^ 2 / (((N + 1 : ℕ) : ℝ) ^ n) ^ 2
        ≤ 2 * Fintype.card (Edge I) ^ 2 * B ^ 2 / ((N + 1 : ℕ) : ℝ) ^ 2 := by
      rw [div_le_div_iff₀ (by positivity) hp']
      have := mul_le_mul_of_nonneg_right h2 (sq_nonneg B)
      nlinarith [this]
    refine (div_le_div_of_nonneg_right h1 (by positivity)).trans (h3.trans (le_of_eq ?_))
    push_cast; rfl

end InjectionStrongLaw
