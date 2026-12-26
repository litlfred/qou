/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesDuality.QhSeriesNormSummable

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `dual_small`

Duality of the `q`-hypergeometric series and the dual series.

Archimedean step: T3 `dual_small`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

theorem dual_small [DecidableEq ι] (h : GenericParam a b q) {m : ℕ} (hm : m < Fintype.card ι) {t : ℂ} (ht : ‖t‖ < 1) (ht' : ‖t * ∏ i, q * a i / b i‖ < 1) :
    nodeSum a b q m t = if m = 0 then (1 - t)⁻¹ else 0 := by
  have hqt : ‖q ^ m * t‖ < 1 := by
    rw [norm_mul, norm_pow]; exact mul_lt_one_of_nonneg_of_lt_one_right (pow_le_one₀ (norm_nonneg _) h.q1.le) (norm_nonneg _) ht
  have h1 : ∀ j, HasSum (fun N => ∑ x ∈ Finset.antidiagonal N, ((q ^ m * t) ^ x.1 * upperTerm a b q j x.1) * (t ^ x.2 * dualTerm a b q j x.2))
      (qhCont (nodeParam a b q j (q ^ m * t)) * qhCont (dualNodeParam a b q j t)) := fun j => by
    have s1 := qhSeries_norm_summable (h.fw j (q ^ m * t)) hqt
    have s2 := qhSeries_norm_summable (h.gw j t) ht'
    rw [qhCont_eq_qhSeries (w := nodeParam a b q j (q ^ m * t)) hqt, qhCont_eq_qhSeries (w := dualNodeParam a b q j t) ht', qhSeries, qhSeries, tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm s1 s2]
    simp only [prod_nodeParam, prod_dualNodeParam] at s1 s2 ⊢
    exact (summable_norm_sum_mul_antidiagonal_of_summable_norm s1 s2).of_norm.hasSum
  have h2 := hasSum_sum (s := Finset.univ) fun j _ => (h1 j).mul_left (nodeWeight b j * (q / b j) ^ m)
  have h3 : ∀ N, ∑ j, nodeWeight b j * (q / b j) ^ m * ∑ x ∈ Finset.antidiagonal N, ((q ^ m * t) ^ x.1 * upperTerm a b q j x.1) * (t ^ x.2 * dualTerm a b q j x.2) =
      t ^ N * if m = 0 then 1 else 0 := fun N => by
    rw [← dual_coeff h.q0 h.a0 h.b0 h.d N hm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_left_comm, Finset.mul_sum (a := t ^ N)]
    congr 1
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [← Finset.mem_antidiagonal.1 hx, pow_add, mul_pow]; ring
  simp only [h3] at h2
  refine h2.unique ?_
  split_ifs
  · simpa using hasSum_geometric_of_norm_lt_one ht
  · simpa using hasSum_zero

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
