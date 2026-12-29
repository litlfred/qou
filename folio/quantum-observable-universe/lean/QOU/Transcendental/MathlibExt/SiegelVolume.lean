import MathlibExt.LatticeSiegelGram
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Function.SpecialFunctions.Inner
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal

/-!
# A Siegel set of frames has finite volume

A frame of `n` vectors in `ℝⁿ` is a point of `(ℝⁿ)ⁿ`, with Lebesgue measure. The frames in the
Siegel set with constants `t`, `u` whose torus coordinates have product at most `Q` form a
measurable set of finite volume. The proof is by induction on `n`: fixing the first vector `v`,
the other vectors have coordinates along `v` bounded by `u ‖v‖`, and their projections orthogonal
to `v` form a Siegel frame in dimension `n` with product bounded by `Q / ‖v‖²`; scaling bounds
the volume of the latter by `‖v‖⁻ⁿ` times that for product bound `1`. The first vector lies in a
ball, since `d_0^{n+1} ≤ t^{(n+1)²} ∏ d_i`.

Archimedean step: T3 volume_siegelFrames_lt_top
-/

open MeasureTheory Finset Module
open LinearMap (BilinForm)
open scoped ENNReal Pointwise

namespace LatticeReduction

/-- The inner product as a bilinear form. -/
noncomputable abbrev ip (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] :
    BilinForm ℝ E := innerₗ E

/-- The frames in the Siegel set with constants `t`, `u` whose lattice has squared covolume at
most `Q`. -/
def siegelFrames (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (t u Q : ℝ) (n : ℕ) :
    Set (Fin n → E) :=
  {b | LinearIndependent ℝ b ∧ IsSiegel (ip E) t u b ∧ ∏ i, sqLen (ip E) b i ≤ Q}

set_option synthInstance.maxHeartbeats 400000 in
/-- **A Siegel set of frames with bounded covolume is measurable and has finite volume**, for
all constants. -/
theorem volume_siegelFrames_lt_top (t u Q : ℝ) (n : ℕ) :
    MeasurableSet (siegelFrames (EuclideanSpace ℝ (Fin n)) t u Q n) ∧
      volume (siegelFrames (EuclideanSpace ℝ (Fin n)) t u Q n) < ∞ := by
  have posDef_ip {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] : PosDef (ip E) :=
    ⟨fun x y => real_inner_comm y x, fun _ hx => real_inner_self_pos.mpr hx⟩
  have ip_apply {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
      ip E x y = inner ℝ x y := rfl
  have measurable_orth {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
      [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E] {n : ℕ}
      (i : Fin n) : Measurable fun b : Fin n → E => orth (ip E) b i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [show (fun b : Fin n → E => orth (ip E) b i) = _ from funext fun b => orth_eq _ b i]
      refine (measurable_pi_apply i).sub (Finset.measurable_sum _ fun j _ => ?_)
      by_cases hj : j < i
      · simp only [if_pos hj]
        change Measurable fun b : Fin n → E => ((inner ℝ (orth (ip E) b j) (b i) : ℝ) /
          inner ℝ (orth (ip E) b j) (orth (ip E) b j)) • orth (ip E) b j
        exact (((ih j hj).inner (measurable_pi_apply i)).div ((ih j hj).inner (ih j hj))).smul
          (ih j hj)
      · simp only [if_neg hj]; exact measurable_const
  have measurable_sqLen {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
      [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E] {n : ℕ}
      (i : Fin n) : Measurable fun b : Fin n → E => sqLen (ip E) b i :=
    (measurable_orth i).inner (measurable_orth i)
  have measurable_coeff {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
      [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E] {n : ℕ}
      (i j : Fin n) : Measurable fun b : Fin n → E => coeff (ip E) b i j :=
    ((measurable_orth j).inner (measurable_pi_apply i)).div (measurable_sqLen j)
  have measurableSet_siegelFrames {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
      [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E] {n : ℕ}
      (t u Q : ℝ) : MeasurableSet (siegelFrames E t u Q n) := by
    have e : siegelFrames E t u Q n = (⋂ i, {b | 0 < sqLen (ip E) b i}) ∩
        ((⋂ i, ⋂ j, ⋂ _ : j < i, {b | |coeff (ip E) b i j| ≤ u}) ∩
          ⋂ i : Fin n, ⋂ j : Fin n, ⋂ _ : (j : ℕ) = i + 1,
            {b | sqLen (ip E) b i ≤ t * sqLen (ip E) b j}) ∩
        {b | ∏ i, sqLen (ip E) b i ≤ Q} := by
      ext b
      simp only [siegelFrames, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter,
        linearIndependent_iff_sqLen_pos posDef_ip, and_assoc]
      exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2.1, h2.2, h3⟩, fun ⟨h1, h2, h2', h3⟩ => ⟨h1, ⟨h2, h2'⟩, h3⟩⟩
    rw [e]
    refine ((MeasurableSet.iInter fun i =>
      measurableSet_lt measurable_const (measurable_sqLen i)).inter
      ((MeasurableSet.iInter fun i => .iInter fun j => .iInter fun _ => measurableSet_le
        (measurable_coeff i j).norm measurable_const).inter
      (MeasurableSet.iInter fun i => .iInter fun j => .iInter fun _ => measurableSet_le
        (measurable_sqLen i) ((measurable_sqLen j).const_mul t)))).inter
      (measurableSet_le (Finset.measurable_prod _ fun i _ => measurable_sqLen i) measurable_const)
  have exists_split {n : ℕ} {v : EuclideanSpace ℝ (Fin (n + 1))} (hv : v ≠ 0) :
      ∃ ψ : EuclideanSpace ℝ (Fin (n + 1)) → ℝ × EuclideanSpace ℝ (Fin n),
        MeasurePreserving ψ ∧ (∀ x, (ψ x).1 = inner ℝ v x / ‖v‖) ∧
          ∀ x y, (inner ℝ (ψ x).2 (ψ y).2 : ℝ) = inner ℝ (perp (ip _) v x) (perp (ip _) v y) := by
    have hv' : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    obtain ⟨β, hβ⟩ := Orthonormal.exists_orthonormalBasis_extension_of_card_eq
      (𝕜 := ℝ) (E := EuclideanSpace ℝ (Fin (n + 1))) (ι := Fin (n + 1)) (by simp)
      (v := fun _ => ‖v‖⁻¹ • v) (s := {0}) (by
        refine ⟨fun i => ?_, fun i j h => absurd (Subsingleton.elim i j) h⟩
        simp [norm_smul, hv'])
    have h0 (x) : β.repr x 0 = inner ℝ v x / ‖v‖ := by
      rw [β.repr_apply_apply, hβ 0 rfl, real_inner_smul_left, div_eq_inv_mul]
    refine ⟨fun x => (β.repr x 0, WithLp.toLp 2 fun i => β.repr x i.succ), ?_, h0, fun x y => ?_⟩
    · have h1 := (volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0).comp
        ((PiLp.volume_preserving_ofLp (Fin (n + 1))).comp β.measurePreserving_repr)
      have h2 := ((MeasurePreserving.id (volume : Measure ℝ)).prod
        (PiLp.volume_preserving_toLp (Fin n))).comp h1
      exact h2
    · have h1 : (inner ℝ x y : ℝ) = β.repr x 0 * β.repr y 0 +
          ∑ i : Fin n, β.repr x i.succ * β.repr y i.succ := by
        rw [← β.repr.inner_map_map x y, PiLp.inner_apply, Fin.sum_univ_succ]
        simp [mul_comm]
      have h2 : (inner ℝ (perp (ip _) v x) (perp (ip _) v y) : ℝ) =
          inner ℝ x y - inner ℝ v x * inner ℝ v y / (‖v‖ * ‖v‖) := by
        rw [perp_apply, perp_apply]
        simp only [ip_apply, inner_sub_left, inner_sub_right, real_inner_smul_left,
          real_inner_smul_right, real_inner_self_eq_norm_mul_norm, real_inner_comm v x]
        field_simp; ring
      rw [h2, h1, h0, h0, PiLp.inner_apply]
      simp only [RCLike.inner_apply, conj_trivial]
      rw [div_mul_div_comm, add_sub_cancel_left]
      exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have volume_siegelFrames_le {n : ℕ} {t u : ℝ} {Q : ℝ} (hQ : 0 < Q) :
      volume (siegelFrames (EuclideanSpace ℝ (Fin n)) t u Q n) ≤
        ENNReal.ofReal (√Q ^ n) * volume (siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n) := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rw [pow_zero, ENNReal.ofReal_one, one_mul]
      exact measure_mono fun b hb => ⟨hb.1, hb.2.1, by simp⟩
    · obtain ⟨r, hr, hrQ⟩ : ∃ r : ℝ, 0 < r ∧ r ^ n = √Q :=
        ⟨√Q ^ (n⁻¹ : ℝ), by positivity, Real.rpow_inv_natCast_pow (Real.sqrt_nonneg _) hn.ne'⟩
      have h1 : siegelFrames (EuclideanSpace ℝ (Fin n)) t u Q n ⊆
          r • siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n := by
        rintro b ⟨h1, h2, h3⟩
        rw [Set.mem_smul_set_iff_inv_smul_mem₀ hr.ne']
        have hg (i j : Fin n) : ip (EuclideanSpace ℝ (Fin n)) ((r⁻¹ • b) i) ((r⁻¹ • b) j) =
            (r ^ 2)⁻¹ * ip _ (b i) (b j) := by
          simp only [Pi.smul_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
          field_simp
        have hc : 0 < (r ^ 2)⁻¹ := by positivity
        refine ⟨?_, (isSiegel_gram posDef_ip posDef_ip hc.ne' hg hc).mpr h2, ?_⟩
        · rw [linearIndependent_iff_sqLen_pos posDef_ip] at h1 ⊢
          exact fun i => (sqLen_gram posDef_ip posDef_ip hc.ne' hg i).symm ▸ mul_pos hc (h1 i)
        · simp only [sqLen_gram posDef_ip posDef_ip hc.ne' hg, Finset.prod_mul_distrib,
            Finset.prod_const, card_univ, Fintype.card_fin]
          rw [inv_pow, ← pow_mul, mul_comm 2 n, pow_mul, hrQ, Real.sq_sqrt hQ.le, ← div_eq_inv_mul]
          exact div_le_one_of_le₀ h3 hQ.le
      refine (measure_mono h1).trans ?_
      rw [Measure.addHaar_smul]
      refine le_of_eq ?_
      congr 2
      rw [Module.finrank_pi_fintype]
      simp only [finrank_euclideanSpace, Fintype.card_fin, sum_const, card_univ, smul_eq_mul]
      rw [pow_mul, hrQ, abs_of_nonneg (by positivity)]
  have volume_siegelFrames_fiber_le {n : ℕ} {t u : ℝ} (hu : 0 ≤ u)
      {v : EuclideanSpace ℝ (Fin (n + 1))}
      (hv : v ≠ 0) :
      volume {w : Fin n → EuclideanSpace ℝ (Fin (n + 1)) |
          (Fin.cons v w : Fin (n + 1) → EuclideanSpace ℝ (Fin (n + 1))) ∈
            siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)} ≤
        ENNReal.ofReal ((2 * u) ^ n) *
          volume (siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n) := by
    obtain ⟨ψ, hψ, h1, h2⟩ := exists_split hv
    have hv' : 0 < ‖v‖ := norm_pos_iff.mpr hv
    have hΨ := (volume_measurePreserving_arrowProdEquivProdArrow ℝ (EuclideanSpace ℝ (Fin n))
      (Fin n)).comp (volume_preserving_pi fun _ : Fin n => hψ)
    set box : Set (Fin n → ℝ) := Set.pi Set.univ fun _ => Set.Icc (-(u * ‖v‖)) (u * ‖v‖)
    have hbox : volume box = ENNReal.ofReal ((2 * u * ‖v‖) ^ n) := by
      rw [volume_pi_pi]
      simp only [Real.volume_Icc, prod_const, card_univ, Fintype.card_fin]
      rw [← ENNReal.ofReal_pow (by nlinarith [mul_nonneg hu hv'.le])]
      congr 2; ring
    have hsub : {w : Fin n → EuclideanSpace ℝ (Fin (n + 1)) |
        (Fin.cons v w : Fin (n + 1) → EuclideanSpace ℝ (Fin (n + 1))) ∈
          siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)} ⊆
        (fun w => (MeasurableEquiv.arrowProdEquivProdArrow ℝ (EuclideanSpace ℝ (Fin n)) (Fin n))
          fun i => ψ (w i)) ⁻¹'
          (box ×ˢ siegelFrames (EuclideanSpace ℝ (Fin n)) t u ((‖v‖ ^ 2)⁻¹) n) := by
      rintro w ⟨hli, hS, hQ⟩
      have hvv : ip _ v v = ‖v‖ ^ 2 := real_inner_self_eq_norm_sq v
      have hg (i j : Fin n) : ip (EuclideanSpace ℝ (Fin n)) (ψ (w i)).2 (ψ (w j)).2 =
          1 * ip _ ((perp (ip _) v ∘ w) i) ((perp (ip _) v ∘ w) j) := by
        rw [one_mul]; exact h2 _ _
      refine ⟨fun i _ => ?_, ?_, ?_, ?_⟩
      · have h3 := hS.coeff_le i.succ 0 (Fin.succ_pos i)
        rw [coeff_cons_zero posDef_ip hli, hvv] at h3
        refine abs_le.mp ?_
        change |(ψ (w i)).1| ≤ _
        have h4 : (ψ (w i)).1 = ip _ v (w i) / ‖v‖ ^ 2 * ‖v‖ := by
          rw [h1, ip_apply]; field_simp
        rw [h4, abs_mul, abs_of_pos hv']
        exact mul_le_mul_of_nonneg_right h3 hv'.le
      · refine (linearIndependent_iff_sqLen_pos posDef_ip).mpr fun i => ?_
        refine (sqLen_gram posDef_ip posDef_ip one_ne_zero hg i).symm ▸ ?_
        rw [one_mul]
        exact sqLen_pos posDef_ip (linearIndependent_perp hli) i
      · exact (isSiegel_gram posDef_ip posDef_ip one_ne_zero hg one_pos).mpr (hS.perp posDef_ip hli)
      · have h3 : ∏ i, sqLen (ip _) (fun i => (ψ (w i)).2) i =
            ∏ i, sqLen (ip _) (perp (ip _) v ∘ w) i :=
          Finset.prod_congr rfl fun i _ =>
            (sqLen_gram posDef_ip posDef_ip one_ne_zero hg i).trans (one_mul _)
        change ∏ i, sqLen (ip _) (fun i => (ψ (w i)).2) i ≤ _
        rw [Fin.prod_univ_succ, sqLen_cons_zero posDef_ip hli, hvv] at hQ
        simp only [sqLen_cons_succ posDef_ip hli] at hQ
        rw [h3, ← one_div, le_div_iff₀' (by positivity)]
        exact hQ
    have hmeas : MeasurableSet
        (box ×ˢ siegelFrames (EuclideanSpace ℝ (Fin n)) t u ((‖v‖ ^ 2)⁻¹) n) :=
      (MeasurableSet.univ_pi fun _ => measurableSet_Icc).prod (measurableSet_siegelFrames _ _ _)
    refine (measure_mono hsub).trans ?_
    refine (hΨ.measure_preimage hmeas.nullMeasurableSet).le.trans ?_
    rw [Measure.volume_eq_prod, Measure.prod_prod, hbox]
    refine (mul_le_mul_right (volume_siegelFrames_le (by positivity)) _).trans ?_
    rw [← mul_assoc, ← ENNReal.ofReal_mul (by positivity)]
    refine le_of_eq ?_
    congr 2
    rw [Real.sqrt_inv, Real.sqrt_sq hv'.le, ← mul_pow, mul_assoc, mul_inv_cancel₀ hv'.ne', mul_one]
  have volume_siegelFrames_succ_le {n : ℕ} {t u : ℝ} (ht : 1 ≤ t) (hu : 0 ≤ u) :
      volume (siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)) ≤
        ENNReal.ofReal ((2 * u) ^ n) *
          volume (siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n) *
          volume (Metric.closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) √(t ^ (n + 1))) := by
    have hS := measurableSet_siegelFrames (E := EuclideanSpace ℝ (Fin (n + 1))) (n := n + 1) t u 1
    have hp := (volume_preserving_piFinSuccAbove
      (fun _ : Fin (n + 1) => EuclideanSpace ℝ (Fin (n + 1))) 0).symm
    rw [← hp.measure_preimage hS.nullMeasurableSet, Measure.volume_eq_prod,
      Measure.prod_apply (hp.measurable hS), ← setLIntegral_const]
    rw [← lintegral_indicator Metric.isClosed_closedBall.measurableSet]
    refine lintegral_mono fun v => ?_
    have hset : Prod.mk v ⁻¹' ((MeasurableEquiv.piFinSuccAbove
        (fun _ : Fin (n + 1) => EuclideanSpace ℝ (Fin (n + 1))) 0).symm ⁻¹'
          siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)) =
        {w : Fin n → EuclideanSpace ℝ (Fin (n + 1)) |
          (Fin.cons v w : Fin (n + 1) → EuclideanSpace ℝ (Fin (n + 1))) ∈
            siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)} := by
      ext w
      simp only [Set.mem_preimage, Set.mem_setOf_eq]
      exact iff_of_eq (congrArg (· ∈ _) (Fin.insertNth_zero' v w))
    rw [hset]
    by_cases hv : v ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) √(t ^ (n + 1)) ∧ v ≠ 0
    · rw [Set.indicator_of_mem hv.1]
      exact volume_siegelFrames_fiber_le hu hv.2
    · refine le_of_eq_of_le ?_ zero_le'
      rw [show {w : Fin n → EuclideanSpace ℝ (Fin (n + 1)) |
          (Fin.cons v w : Fin (n + 1) → EuclideanSpace ℝ (Fin (n + 1))) ∈
            siegelFrames (EuclideanSpace ℝ (Fin (n + 1))) t u 1 (n + 1)} = ∅ from ?_, measure_empty]
      refine Set.eq_empty_of_forall_notMem fun w hw => hv ⟨?_, hw.1.ne_zero 0⟩
      obtain ⟨hli, hS, hQ⟩ := hw
      have h1 := hS.sqLen_zero_pow_le posDef_ip ht
      rw [sqLen_cons_zero posDef_ip hli] at h1
      have h2 : ip _ v v ^ (n + 1) ≤ (t ^ (n + 1)) ^ (n + 1) :=
        h1.trans (mul_le_of_le_one_right (by positivity) hQ)
      have h3 := le_of_pow_le_pow_left₀ (Nat.succ_ne_zero n) (by positivity) h2
      rw [mem_closedBall_zero_iff]
      refine Real.le_sqrt_of_sq_le ?_
      rwa [ip_apply, real_inner_self_eq_norm_sq] at h3
  have hS := measurableSet_siegelFrames (E := EuclideanSpace ℝ (Fin n)) (n := n) t u Q
  refine ⟨hS, ?_⟩
  have key : ∀ n, volume (siegelFrames (EuclideanSpace ℝ (Fin n)) (max t 1) (max u 0) 1 n) < ∞ := by
    intro n
    induction n with
    | zero => exact (measure_mono (Set.subset_univ _)).trans_lt (by simp [volume_pi])
    | succ n ih =>
      exact (volume_siegelFrames_succ_le (le_max_right _ _) (le_max_right _ _)).trans_lt
        (ENNReal.mul_lt_top (ENNReal.mul_lt_top ENNReal.ofReal_lt_top ih)
          measure_closedBall_lt_top)
  refine (measure_mono (t := siegelFrames _ (max t 1) (max u 0) (max Q 1) n) ?_).trans_lt
    ((volume_siegelFrames_le (by positivity)).trans_lt
      (ENNReal.mul_lt_top ENNReal.ofReal_lt_top (key n)))
  exact fun b hb => ⟨hb.1, hb.2.1.mono posDef_ip (le_max_left _ _) (le_max_left _ _),
    hb.2.2.trans (le_max_left _ _)⟩

end LatticeReduction
