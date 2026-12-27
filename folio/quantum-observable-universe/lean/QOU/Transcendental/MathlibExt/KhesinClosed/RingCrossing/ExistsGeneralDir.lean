import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.DenseDet3

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `exists_general_dir`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 exists_general_dir
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- A direction in general position for a curve that passes through `x` with given velocities. -/
lemma exists_general_dir {a : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) (x p q : E3) (T : Finset ℝ)
    (v : ℝ → E3) (hD : ∀ t ∈ T, det3 p q (v t) ≠ 0) (hT : ∀ t ∈ Icc 0 a, η t = x → t ∈ T) :
    ∃ N : E3, N ⬝ᵥ N = 1 ∧ (∀ t ∈ T, det3 N (v t) p ≠ 0) ∧
      ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = x + c • N → t ∈ T := by
  have hO : IsOpen (⋂ t ∈ T, {N : E3 | det3 N (v t) p ≠ 0}) ∧
      Dense (⋂ t ∈ T, {N : E3 | det3 N (v t) p ≠ 0}) := by
    clear hT
    induction T using Finset.induction_on with
    | empty => simp [dense_univ]
    | insert t T _ ih =>
      obtain ⟨h1, h2⟩ := ih fun t ht => hD t (Finset.mem_insert_of_mem ht)
      rw [Finset.set_biInter_insert]
      exact ⟨(isOpen_det3 _ _).inter h1, (dense_det3 ⟨q, hD t (Finset.mem_insert_self t T)⟩
        ).inter_of_isOpen_left h2 (isOpen_det3 _ _)⟩
  obtain ⟨L, hL, hLO⟩ := (hη.dense_compl_cone x).exists_mem_open hO.1 hO.2.nonempty
  have hL0 : L ≠ 0 := by
    rintro rfl
    exact hL ⟨(0, 0), ⟨mem_univ _, le_rfl, hη.nonneg⟩, zero_smul _ _⟩
  have hp := nrm_pos_of_ne hL0
  refine ⟨(nrm L)⁻¹ • L, ?_, fun t ht => ?_, fun t ht c hc => ?_⟩
  · rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← nrm_sq]
    field_simp
  · have h1 : det3 ((nrm L)⁻¹ • L) (v t) p = (nrm L)⁻¹ * det3 L (v t) p := by
      simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [h1]
    exact mul_ne_zero (inv_ne_zero hp.ne') (mem_iInter₂.1 hLO t ht)
  · rcases eq_or_ne c 0 with rfl | hc0
    · exact hT t ht (by simpa using hc)
    · refine absurd ⟨(-(nrm L / c), t), ⟨mem_univ _, ht⟩, ?_⟩ hL
      beta_reduce
      rw [hc, sub_add_cancel_left, neg_smul_neg, smul_smul, smul_smul]
      have : nrm L / c * c * (nrm L)⁻¹ = 1 := by field_simp
      rw [this, one_smul]

end MathlibExt.KhesinClosed
