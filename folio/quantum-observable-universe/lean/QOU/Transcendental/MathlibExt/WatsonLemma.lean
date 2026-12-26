import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Watson's lemma for a dilated kernel in any dimension

Bean qou-vlow. Let `V` be a real normed space of finite dimension `n` with an additive Haar measure,
`k : V → ℝ` a kernel, and `h : V → E` a function with an expansion at the origin in homogeneous
terms, `‖h x - ∑_{j<m} p_j x‖ ≤ K ‖x‖^m` for all `x`, where `p_j (t x) = t^j p_j x` for `t > 0`. If
`k p_j` and `‖x‖^m k` are integrable, then for every `t > 0`

  `‖∫ k (t x) h x dx - ∑_{j<m} t^{-(n+j)} ∫ k p_j‖ ≤ K t^{-(n+m)} ∫ ‖x‖^m |k|`.

**Why.** Subtract the expansion under the integral. After `y = t x` each homogeneous term gives its
power of `t`, and so does the bound for the remainder.

The bound on `h` is asked everywhere. A function that has the expansion near `0` only, with terms of
growth at most `‖x‖^j`, satisfies it after being cut off to a neighbourhood of `0`, because away from
`0` each `‖x‖^j` with `j < m` is at most a constant times `‖x‖^m`. So the part of the integral far
from `0` needs no separate estimate.

For `k x = exp (-‖x‖²)` and `t = √N` this is the expansion of a Gaussian integral in powers of
`1/√N`, the real step in Propositions 3.2 and 3.5 of T. Ohtsuki, *On the asymptotic expansion of the
Kashaev invariant of the 5₂ knot* (`library/ki52`).

Archimedean step: T3 norm_integral_dilate_sub_le
-/

set_option autoImplicit false

namespace WatsonLemma

open MeasureTheory Module

/-- **Watson's lemma, with an explicit error.** -/
theorem norm_integral_dilate_sub_le {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] (μ : Measure V) [μ.IsAddHaarMeasure]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {k : V → ℝ} {h : V → E} {p : ℕ → V → E} {m : ℕ} {K : ℝ}
    (hh : AEStronglyMeasurable h μ) (hp : ∀ j < m, ∀ t : ℝ, 0 < t → ∀ x, p j (t • x) = t ^ j • p j x)
    (hpm : ∀ j < m, AEStronglyMeasurable (p j) μ)
    (hkp : ∀ j < m, Integrable (fun x => k x • p j x) μ)
    (hk : AEStronglyMeasurable k μ) (hkm : Integrable (fun x => ‖x‖ ^ m * |k x|) μ)
    (hb : ∀ x, ‖h x - ∑ j ∈ Finset.range m, p j x‖ ≤ K * ‖x‖ ^ m) {t : ℝ} (ht : 0 < t) :
    ‖(∫ x, k (t • x) • h x ∂μ)
        - ∑ j ∈ Finset.range m, (t ^ (finrank ℝ V + j))⁻¹ • ∫ x, k x • p j x ∂μ‖
      ≤ K * ((t ^ (finrank ℝ V + m))⁻¹ * ∫ x, ‖x‖ ^ m * |k x| ∂μ) := by
  have ht0 : t ≠ 0 := ht.ne'
  have hterm : ∀ j < m, (fun x => k (t • x) • p j x)
      = fun x => (t ^ j)⁻¹ • (fun y => k y • p j y) (t • x) := by
    intro j hj
    funext x
    dsimp only
    rw [hp j hj t ht, smul_comm (k (t • x)), inv_smul_smul₀ (pow_ne_zero j ht0)]
  have hrem : (fun x => ‖x‖ ^ m * |k (t • x)|)
      = fun x => (t ^ m)⁻¹ • (fun y => ‖y‖ ^ m * |k y|) (t • x) := by
    funext x
    simp only [norm_smul, Real.norm_of_nonneg ht.le, mul_pow, smul_eq_mul]
    field_simp
  have hpi : ∀ j < m, Integrable (fun x => k (t • x) • p j x) μ := by
    intro j hj
    rw [hterm j hj]
    exact ((hkp j hj).comp_smul ht0).smul _
  have hri : Integrable (fun x => K * (‖x‖ ^ m * |k (t • x)|)) μ := by
    refine Integrable.const_mul ?_ K
    rw [hrem]
    exact Integrable.smul (t ^ m)⁻¹ (hkm.comp_smul ht0)
  have hkt : AEStronglyMeasurable (fun x => k (t • x)) μ :=
    hk.comp_quasiMeasurePreserving (Measure.quasiMeasurePreserving_smul μ ht0)
  have hle : ∀ x, ‖k (t • x) • (h x - ∑ j ∈ Finset.range m, p j x)‖
      ≤ K * (‖x‖ ^ m * |k (t • x)|) := by
    intro x
    rw [norm_smul, Real.norm_eq_abs]
    calc _ ≤ |k (t • x)| * (K * ‖x‖ ^ m) := mul_le_mul_of_nonneg_left (hb x) (abs_nonneg _)
      _ = _ := by ring
  have hdi : Integrable (fun x => k (t • x) • (h x - ∑ j ∈ Finset.range m, p j x)) μ :=
    hri.mono' (hkt.smul (hh.sub (Finset.aestronglyMeasurable_fun_sum _ fun j hj =>
      hpm j (Finset.mem_range.1 hj)))) (Filter.Eventually.of_forall hle)
  have hsum : ∫ x, ∑ j ∈ Finset.range m, k (t • x) • p j x ∂μ
      = ∑ j ∈ Finset.range m, (t ^ (finrank ℝ V + j))⁻¹ • ∫ x, k x • p j x ∂μ := by
    rw [integral_finset_sum _ fun j hj => hpi j (Finset.mem_range.1 hj)]
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [hterm j (Finset.mem_range.1 hj), integral_smul,
      Measure.integral_comp_smul_of_nonneg μ (fun y => k y • p j y) t (hR := ht.le), smul_smul, pow_add, mul_inv, mul_comm]
  have hsplit : ∫ x, k (t • x) • h x ∂μ
      = (∫ x, k (t • x) • (h x - ∑ j ∈ Finset.range m, p j x) ∂μ)
        + ∫ x, ∑ j ∈ Finset.range m, k (t • x) • p j x ∂μ := by
    rw [← integral_add hdi (integrable_finset_sum _ fun j hj => hpi j (Finset.mem_range.1 hj))]
    refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
    dsimp only
    rw [smul_sub, Finset.smul_sum, sub_add_cancel]
  rw [hsplit, hsum, add_sub_cancel_right]
  refine (norm_integral_le_of_norm_le hri (Filter.Eventually.of_forall hle)).trans_eq ?_
  rw [integral_const_mul, hrem, integral_smul,
    Measure.integral_comp_smul_of_nonneg μ (fun y => ‖y‖ ^ m * |k y|) t (hR := ht.le), smul_smul, pow_add, mul_inv, smul_eq_mul, mul_comm (t ^ m)⁻¹]

end WatsonLemma
