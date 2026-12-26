import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralMulEqZero

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integral_sq_le`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- **Second moment** of the sum over injections of centred, bounded terms. -/
theorem integral_sq_le {B : ℝ} {F : (I ↪ ℕ) → (Edge I → ℝ) → ℝ} (hF : ∀ g, Measurable (F g))
    (hB : ∀ g z, |F g z| ≤ B) (h0 : ∀ g, ∫ z, F g z ∂(Measure.pi fun _ : Edge I => ν) = 0) (N : ℕ) :
    ∫ y, (∑ g ∈ injections I N, F g fun e => y (edgeLabel g e)) ^ 2 ∂(arrayLaw ν) ≤ (sharedPairs I N).card * B ^ 2 := by
  have hm (g : I ↪ ℕ) : Measurable fun y : OffDiagPair → ℝ => F g fun e => y (edgeLabel g e) :=
    (hF g).comp (measurable_eval_edges g)
  have hbd (g g' : I ↪ ℕ) (y : OffDiagPair → ℝ) :
      ‖(F g fun e => y (edgeLabel g e)) * F g' fun e => y (edgeLabel g' e)‖ ≤ B ^ 2 := by
    rw [norm_mul, pow_two, Real.norm_eq_abs, Real.norm_eq_abs]
    exact mul_le_mul (hB _ _) (hB _ _) (abs_nonneg _) ((abs_nonneg _).trans (hB g fun _ => 0))
  have hint (g g' : I ↪ ℕ) :
      Integrable (fun y => (F g fun e => y (edgeLabel g e)) * F g' fun e => y (edgeLabel g' e)) (arrayLaw ν) :=
    Integrable.of_bound ((hm g).mul (hm g')).aestronglyMeasurable (B ^ 2)
      (Eventually.of_forall (hbd g g'))
  have h1 : ∫ y, (∑ g ∈ injections I N, F g fun e => y (edgeLabel g e)) ^ 2 ∂(arrayLaw ν)
      = ∑ p ∈ injections I N ×ˢ injections I N,
        ∫ y, (F p.1 fun e => y (edgeLabel p.1 e)) * F p.2 fun e => y (edgeLabel p.2 e) ∂(arrayLaw ν) := by
    rw [← integral_finset_sum _ fun p _ => hint p.1 p.2]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [pow_two, Finset.sum_mul_sum]
    rw [Finset.sum_product]
  have h2 : ∑ p ∈ injections I N ×ˢ injections I N,
        ∫ y, (F p.1 fun e => y (edgeLabel p.1 e)) * F p.2 fun e => y (edgeLabel p.2 e) ∂(arrayLaw ν)
      = ∑ p ∈ sharedPairs I N,
        ∫ y, (F p.1 fun e => y (edgeLabel p.1 e)) * F p.2 fun e => y (edgeLabel p.2 e) ∂(arrayLaw ν) := by
    refine (Finset.sum_subset (Finset.filter_subset _ _) fun p hp hp' => ?_).symm
    refine integral_mul_eq_zero ν (fun e e' he => hp' ?_) (hF _) (hF _) (h0 _)
    exact Finset.mem_filter.2 ⟨hp, e, e', he⟩
  rw [h1, h2, ← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun p _ => ?_
  refine (le_abs_self _).trans ?_
  have := norm_integral_le_of_norm_le_const (μ := arrayLaw ν) (Eventually.of_forall (hbd p.1 p.2))
  simpa using this

end InjectionStrongLaw
