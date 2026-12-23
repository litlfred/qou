import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.NormLeOne

/-!
# Balancing by units

Let `K` be a number field, of degree `d`. A point `x` of the mixed space `K ⊗ ℝ` with nonzero norm
can be moved by a unit of `𝓞 K` so that its absolute values at all infinite places are within a
fixed factor of the geometric mean `N(x)^{1/d}`: `exists_unit_smul_log_le`. This is Dirichlet's
unit theorem in the form used by reduction theory: it balances the torus coordinates of a
Siegel set over `K` across the places.

The proof moves `x` into the fundamental cone (`exists_unit_smul_mem`) and rescales it by a
positive real to norm one. The points of the cone of norm at most one form a bounded set
(`isBounded_normLeOne`), so every absolute value of the rescaled point is at most a constant `C`.
Its logarithms `b_w` are therefore bounded above by `log C`, and their sum weighted by the
multiplicities is the logarithm of the norm, which is zero. Each `b_w` is then minus the weighted
sum of the others, and is bounded below as well, since the multiplicities are one or two.

Archimedean step: T3 exists_unit_smul_log_le
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace NumberField.Units Module Finset Bornology

variable (K : Type*) [Field K] [NumberField K]

/-- **Balancing by units.** There is a constant `R` such that every point `x` of the mixed space
with nonzero norm has a unit multiple `u • x` whose logarithmic absolute values at all infinite
places are within `R` of `log N(x) / d`. -/
theorem exists_unit_smul_log_le : ∃ R : ℝ, ∀ x : mixedSpace K, mixedEmbedding.norm x ≠ 0 →
    ∃ u : (𝓞 K)ˣ, ∀ w : InfinitePlace K,
      |Real.log (normAtPlace w (u • x)) -
        Real.log (mixedEmbedding.norm x) * (finrank ℚ K : ℝ)⁻¹| ≤ R := by
  -- one bound `C` for all absolute values on the bounded set `normLeOne K`
  have hS := fundamentalCone.isBounded_normLeOne K
  have hpl (w : InfinitePlace K) :
      IsBounded ((fun z => normAtPlace w z) '' fundamentalCone.normLeOne K) := by
    rcases isReal_or_isComplex w with hw | hw
    · obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.mp
        (forall_isBounded_image_eval_iff.mpr hS.image_fst ⟨w, hw⟩)
      refine isBounded_iff_forall_norm_le.mpr ⟨C, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      rw [Real.norm_of_nonneg (normAtPlace_nonneg w z), normAtPlace_apply_of_isReal hw]
      exact hC _ ⟨z.1, ⟨z, hz, rfl⟩, rfl⟩
    · obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.mp
        (forall_isBounded_image_eval_iff.mpr hS.image_snd ⟨w, hw⟩)
      refine isBounded_iff_forall_norm_le.mpr ⟨C, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      rw [Real.norm_of_nonneg (normAtPlace_nonneg w z), normAtPlace_apply_of_isComplex hw]
      exact hC _ ⟨z.2, ⟨z, hz, rfl⟩, rfl⟩
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.mp (isBounded_iUnion.mpr hpl)
  have hCz (w : InfinitePlace K) (z) (hz : z ∈ fundamentalCone.normLeOne K) :
      normAtPlace w z ≤ C := by
    have := hC _ (Set.mem_iUnion.mpr ⟨w, z, hz, rfl⟩)
    rwa [Real.norm_of_nonneg (normAtPlace_nonneg w z)] at this
  set L := Real.log (max C 1)
  have hL : 0 ≤ L := Real.log_nonneg (le_max_right _ _)
  refine ⟨2 * Fintype.card (InfinitePlace K) * L, fun x hx => ?_⟩
  obtain ⟨u, hu⟩ := fundamentalCone.exists_unit_smul_mem hx
  refine ⟨u, ?_⟩
  set y := u • x
  have hy : mixedEmbedding.norm y = mixedEmbedding.norm x := norm_unit_smul u x
  have hn : ∀ w, normAtPlace w y ≠ 0 := mixedEmbedding.norm_ne_zero_iff.mp (hy ▸ hx)
  have hd : (finrank ℚ K : ℝ) ≠ 0 := by exact_mod_cast (finrank_pos (R := ℚ) (M := K)).ne'
  have hNx : 0 < mixedEmbedding.norm x :=
    lt_of_le_of_ne (mixedEmbedding.norm_nonneg x) (Ne.symm hx)
  -- the rescaling factor `c = N(x)^{-1/d}`
  set c := Real.exp (-(Real.log (mixedEmbedding.norm x) * (finrank ℚ K : ℝ)⁻¹))
  have hc : 0 < c := Real.exp_pos _
  set z := c • y
  have hzw (w : InfinitePlace K) : Real.log (normAtPlace w z) =
      Real.log (normAtPlace w y) - Real.log (mixedEmbedding.norm x) * (finrank ℚ K : ℝ)⁻¹ := by
    rw [normAtPlace_smul, abs_of_pos hc, Real.log_mul hc.ne' (hn w), Real.log_exp]
    ring
  have hNz : mixedEmbedding.norm z = 1 := by
    rw [norm_smul, abs_of_pos hc, hy, ← Real.exp_nat_mul, mul_neg, ← mul_assoc,
      mul_comm (finrank ℚ K : ℝ), mul_assoc, mul_inv_cancel₀ hd, mul_one, Real.exp_neg,
      Real.exp_log hNx, inv_mul_cancel₀ hNx.ne']
  have hz : z ∈ fundamentalCone.normLeOne K :=
    fundamentalCone.mem_normLeOne.mpr ⟨fundamentalCone.smul_mem_of_mem hu hc.ne', hNz.le⟩
  have hnz : ∀ w, normAtPlace w z ≠ 0 :=
    mixedEmbedding.norm_ne_zero_iff.mp (by rw [hNz]; exact one_ne_zero)
  set b : InfinitePlace K → ℝ := fun w => Real.log (normAtPlace w z)
  -- the upper bound
  have hup (w : InfinitePlace K) : b w ≤ L := by
    have h0 : 0 < normAtPlace w z := lt_of_le_of_ne (normAtPlace_nonneg w z) (Ne.symm (hnz w))
    exact Real.log_le_log h0 ((hCz w z hz).trans (le_max_left _ _))
  -- the weighted sum of the `b w` is zero
  have hsum : ∑ w, (mult w : ℝ) * b w = 0 := by
    have e1 : Real.log (mixedEmbedding.norm z) = ∑ w, (mult w : ℝ) * b w := by
      rw [mixedEmbedding.norm_apply, Real.log_prod _ _ fun w _ => pow_ne_zero _ (hnz w)]
      exact Finset.sum_congr rfl fun w _ => Real.log_pow _ _
    rw [← e1, hNz, Real.log_one]
  -- each weighted term is at most `2 L`, since the multiplicities are one or two
  have hm2 (v : InfinitePlace K) : (mult v : ℝ) ≤ 2 := by
    rcases isReal_or_isComplex v with hv | hv
    · rw [show mult v = 1 from mult_isReal ⟨v, hv⟩]; norm_num
    · rw [show mult v = 2 from mult_isComplex ⟨v, hv⟩]; norm_num
  have hf (v : InfinitePlace K) : (mult v : ℝ) * b v ≤ 2 * L := by
    have : (1 : ℝ) ≤ mult v := by exact_mod_cast mult_pos
    by_cases hb : 0 ≤ b v
    · nlinarith [hup v, hm2 v]
    · nlinarith
  -- the lower bound: `2 L - mult w * b w` is one of the nonnegative terms summing to `2 d' L`
  have hlow (w : InfinitePlace K) : -(2 * (Fintype.card (InfinitePlace K) - 1) * L) ≤ b w := by
    have h5 : 2 * L - (mult w : ℝ) * b w ≤ ∑ v, (2 * L - (mult v : ℝ) * b v) :=
      Finset.single_le_sum (f := fun v => 2 * L - (mult v : ℝ) * b v)
        (fun v _ => sub_nonneg.mpr (hf v)) (mem_univ w)
    rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h5
    have h4 : (1 : ℝ) ≤ mult w := by exact_mod_cast mult_pos
    have hcard : (1 : ℝ) ≤ Fintype.card (InfinitePlace K) := by exact_mod_cast Fintype.card_pos
    by_cases hb : 0 ≤ b w
    · nlinarith
    · nlinarith [hm2 w]
  intro w
  rw [← hzw]
  change |b w| ≤ _
  have hcard : (1 : ℝ) ≤ Fintype.card (InfinitePlace K) := by exact_mod_cast Fintype.card_pos
  rw [abs_le]
  constructor
  · nlinarith [hlow w]
  · nlinarith [hup w]

end NumberField.mixedEmbedding
