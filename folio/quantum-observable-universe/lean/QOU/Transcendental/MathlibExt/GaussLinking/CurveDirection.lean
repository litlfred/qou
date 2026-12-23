import QOU.Transcendental.MathlibExt.GaussLinking.CurvePotential
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# A direction not covered by a closed curve

The cone over a rectifiable curve in `ℝ³` has Hausdorff dimension at most `2`. So for a point `x`
off the closed curve `η`, almost every unit vector `N` satisfies `x ∈ V N a η`
(`ClosedCurve.exists_dir`), and `N` can be chosen in any prescribed nonempty open cone.

Archimedean step: T2 Hausdorff dimension of the cone over a curve
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

namespace ClosedCurve

variable {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η)

include h

lemma intervalIntegrable_deriv {s t : ℝ} (hs : s ∈ Icc 0 a) (ht : t ∈ Icc 0 a) :
    IntervalIntegrable (deriv η) volume s t := by
  obtain ⟨B, _, hB⟩ := h.ae_deriv
  haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a)) := inferInstance
  have h1 : IntegrableOn (deriv η) (Ioc 0 a) :=
    Integrable.of_bound (sm_deriv (η := η)).aestronglyMeasurable B hB
  refine ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 h1).mono_set ?_
  rw [uIcc_of_le h.nonneg]
  exact uIcc_subset_Icc hs ht

/-- The curve is Lipschitz on `[0, a]`. -/
lemma exists_lipschitz : ∃ K : NNReal, LipschitzOnWith K η (Icc 0 a) := by
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  obtain ⟨C, hC, B', hB'⟩ := h.ex
  refine ⟨⟨B, hB0⟩, LipschitzOnWith.of_dist_le_mul fun s hs t ht => ?_⟩
  have hsub : uIcc t s ⊆ Icc 0 a := uIcc_subset_Icc ht hs
  have hft := integral_eq_of_hasDerivAt_off_countable η (deriv η) hC (h.cont.mono hsub)
    (fun u hu => ((hB' u ⟨⟨(le_min ht.1 hs.1).trans_lt hu.1.1,
      hu.1.2.trans_le (max_le ht.2 hs.2)⟩, hu.2⟩).1).hasDerivAt)
    (h.intervalIntegrable_deriv ht hs)
  rw [dist_eq_norm, ← hft, Real.dist_eq]
  refine intervalIntegral.norm_integral_le_of_norm_le_const_ae ?_
  filter_upwards [(ae_restrict_iff' measurableSet_Ioc).1 hB] with u hu huI
  exact hu ⟨(le_min ht.1 hs.1).trans_lt huI.1, huI.2.trans (max_le ht.2 hs.2)⟩

/-- The cone over the curve seen from `x`. -/
lemma dense_compl_cone (x : E3) :
    Dense ((fun p : ℝ × ℝ => p.1 • (x - η p.2)) '' (univ ×ˢ Icc 0 a))ᶜ := by
  obtain ⟨K, hK⟩ := h.exists_lipschitz
  refine dense_compl_of_dimH_lt_finrank ?_
  have hf : LipschitzOnWith (max 1 K) (fun p : ℝ × ℝ => (p.1, x - η p.2)) (univ ×ˢ Icc 0 a) := by
    refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
    rw [Prod.dist_eq]
    refine max_le ?_ ?_
    · have h1 : dist p.1 q.1 ≤ dist p q := le_max_left _ _
      have h2 : (1 : ℝ) ≤ (max 1 K : NNReal) := by exact_mod_cast le_max_left 1 K
      exact h1.trans (le_mul_of_one_le_left dist_nonneg h2)
    · have h1 : dist p.2 q.2 ≤ dist p q := le_max_right _ _
      have h2 : (K : ℝ) ≤ (max 1 K : NNReal) := by exact_mod_cast le_max_right 1 K
      have h3 := hK.dist_le_mul p.2 hp.2 q.2 hq.2
      rw [dist_sub_left]
      exact h3.trans (mul_le_mul h2 h1 dist_nonneg (NNReal.coe_nonneg _))
  have hg : ContDiff ℝ 1 (fun p : ℝ × E3 => p.1 • p.2) := contDiff_fst.smul contDiff_snd
  have e : (fun p : ℝ × ℝ => p.1 • (x - η p.2)) '' (univ ×ˢ Icc 0 a) =
      (fun p : ℝ × E3 => p.1 • p.2) ''
        ((fun p : ℝ × ℝ => (p.1, x - η p.2)) '' (univ ×ˢ Icc 0 a)) := by
    rw [← image_comp]; rfl
  rw [e]
  have h1 := (hg.contDiffOn (s := univ)).dimH_image_le convex_univ
    (subset_univ ((fun p : ℝ × ℝ => (p.1, x - η p.2)) '' (univ ×ˢ Icc 0 a)))
  have h2 := hf.dimH_image_le.trans (dimH_mono (subset_univ _))
  rw [Real.dimH_univ_eq_finrank] at h2
  refine (h1.trans h2).trans_lt ?_
  simp only [Module.finrank_prod, Module.finrank_self, Module.finrank_pi, Fintype.card_fin]
  norm_num

/-- A unit vector in any nonempty open cone avoids the curve seen from `x`. -/
lemma exists_dir {x : E3} (hx : ∀ t ∈ Icc 0 a, x ≠ η t) {O : Set E3} (hO : IsOpen O)
    (hne : O.Nonempty) (hcone : ∀ r ∈ O, ∀ c : ℝ, 0 < c → c • r ∈ O) :
    ∃ N ∈ O, N ⬝ᵥ N = 1 ∧ x ∈ V N a η := by
  obtain ⟨L, hL, hLO⟩ := (h.dense_compl_cone x).exists_mem_open hO hne
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, h.nonneg⟩
  have hL0 : L ≠ 0 := by
    rintro rfl
    exact hL ⟨(0, 0), ⟨mem_univ _, h0⟩, zero_smul _ _⟩
  have hp := nrm_pos_of_ne hL0
  have hN1 : ((nrm L)⁻¹ • L) ⬝ᵥ ((nrm L)⁻¹ • L) = 1 := by
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← nrm_sq]
    field_simp
  refine ⟨(nrm L)⁻¹ • L, hcone L hLO _ (inv_pos.2 hp), hN1, fun t ht => ?_⟩
  obtain ⟨N, hN⟩ : ∃ N, N = (nrm L)⁻¹ • L := ⟨_, rfl⟩
  rw [← hN] at hN1 ⊢
  obtain ⟨r, hr⟩ : ∃ r, r = x - η t := ⟨_, rfl⟩
  change 0 < nrm (x - η t) + N ⬝ᵥ (x - η t)
  rw [← hr]
  have hr0 : r ≠ 0 := hr ▸ sub_ne_zero.2 (hx t ht)
  have hq := nrm_pos_of_ne hr0
  -- `|r + |r| N|² = 2 |r| (|r| + N · r)`
  have hsq : nrm (r + nrm r • N) ^ 2 = 2 * nrm r * (nrm r + N ⬝ᵥ r) := by
    rw [nrm_sq, add_dotProduct, dotProduct_add, dotProduct_add, smul_dotProduct, dotProduct_smul,
      smul_dotProduct, dotProduct_smul, hN1, ← nrm_sq, dotProduct_comm r N]
    simp only [smul_eq_mul]
    ring
  have hne : r + nrm r • N ≠ 0 := fun e => hL ⟨(-(nrm L / nrm r), t), ⟨mem_univ _, ht⟩, by
    have h1 : r = -(nrm r • N) := eq_neg_of_add_eq_zero_left e
    change (-(nrm L / nrm r)) • (x - η t) = L
    rw [← hr]
    generalize nrm r = q at hq h1
    rw [h1, neg_smul_neg, smul_smul, div_mul_cancel₀ _ hq.ne', hN, smul_smul,
      mul_inv_cancel₀ hp.ne', one_smul]⟩
  have h2 := pow_pos (nrm_pos_of_ne hne) 2
  rw [hsq] at h2
  exact pos_of_mul_pos_right h2 (by positivity)

/-- Some unit vector avoids the curve seen from `x`. -/
lemma exists_dir' {x : E3} (hx : ∀ t ∈ Icc 0 a, x ≠ η t) :
    ∃ N, N ⬝ᵥ N = 1 ∧ x ∈ V N a η := by
  obtain ⟨N, _, h1⟩ := h.exists_dir hx isOpen_univ univ_nonempty (fun _ _ _ _ => mem_univ _)
  exact ⟨N, h1⟩

end ClosedCurve

end MathlibExt.GaussLinking
