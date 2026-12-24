import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormGCoefLe

/-!
# `GaroufalidisWheelerStateSeries`, step 2 of 6: `differentiableOn_gA_gB`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: T2 differentiableOn_gA_gB
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- `A` and `B` along a differentiable curve. -/
theorem differentiableOn_gA_gB {s : Set ℂ} (hs : IsOpen s) {α η : ℂ → ℂ}
    (hα : DifferentiableOn ℂ α s) (hη : DifferentiableOn ℂ η s) (h1 : ∀ b ∈ s, ‖α b‖ < 1) :
    DifferentiableOn ℂ (fun b => gA (α b) (η b)) s ∧
      DifferentiableOn ℂ (fun b => gB (α b) (η b)) s := by
  have key : ∀ b₀ ∈ s, DifferentiableAt ℂ (fun b => gA (α b) (η b)) b₀ ∧
      DifferentiableAt ℂ (fun b => gB (α b) (η b)) b₀ := by
    intro b₀ hb
    obtain ⟨r, r1, r2⟩ := exists_between (h1 b₀ hb)
    have r0 : 0 < r := (norm_nonneg _).trans_lt r1
    set R : ℝ := ‖η b₀‖ + 1
    have c1 := ((hα b₀ hb).differentiableAt (hs.mem_nhds hb)).continuousAt.norm
    have c2 := ((hη b₀ hb).differentiableAt (hs.mem_nhds hb)).continuousAt.norm
    obtain ⟨U, hU, oU, bU⟩ := mem_nhds_iff.1 (((c1.eventually (gt_mem_nhds r1)).and
      (c2.eventually (gt_mem_nhds (lt_add_one ‖η b₀‖)))).and (hs.mem_nhds hb))
    have hrn : ‖(r : ℂ)‖ < 1 := by rwa [norm_real, Real.norm_of_nonneg r0.le]
    have sm := summable_g (ofReal_ne_zero.2 r0.ne') hrn (R : ℂ)
    have hR : 0 ≤ R := by positivity
    have nR : ∀ k : ℕ, ‖(R : ℂ) ^ k‖ = R ^ k := fun k => by
      rw [norm_pow, norm_real, Real.norm_of_nonneg hR]
    have dα : DifferentiableOn ℂ α U := hα.mono fun b hb => (hU hb).2
    have dη : DifferentiableOn ℂ η U := hη.mono fun b hb => (hU hb).2
    have np : ∀ b ∈ U, ∀ j : ℕ, 1 - α b ^ (j + 1) ≠ 0 := fun b hb j =>
      one_sub_pow_ne (((hU hb).1.1).trans r2) j
    have dc : ∀ k, DifferentiableOn ℂ (fun b => gCoef (α b) k) U := fun k => by
      unfold gCoef qPochFin
      refine DifferentiableOn.div ((dα.pow _).const_mul _)
        ((DifferentiableOn.fun_finset_prod fun i _ => (dα.mul (dα.pow i)).const_sub 1).pow 2) ?_
      intro b hb
      refine pow_ne_zero 2 (Finset.prod_ne_zero_iff.2 fun i _ => ?_)
      rw [← pow_succ']; exact np b hb i
    have dh : ∀ k, DifferentiableOn ℂ (fun b => harm (α b) k) U := fun k => by
      unfold harm
      refine DifferentiableOn.fun_sum fun j hj => ?_
      refine ((dα.pow j).const_add 1).div ((dα.pow j).const_sub 1) fun b hb => ?_
      obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (Finset.mem_Icc.1 hj).1
      exact np b hb i
    constructor
    · refine (differentiableOn_tsum_of_summable_norm sm.1.norm
        (fun k => (dc k).mul (dη.pow k)) oU fun k b hb => ?_).differentiableAt (oU.mem_nhds bU)
      show ‖gCoef (α b) k * η b ^ k‖ ≤ _
      rw [norm_mul, norm_mul, nR, norm_pow]
      exact mul_le_mul (norm_gCoef_le (hU hb).1.1.le r2 k).1
        (pow_le_pow_left₀ (norm_nonneg _) (hU hb).1.2.le k) (by positivity) (norm_nonneg _)
    · refine (differentiableOn_tsum_of_summable_norm sm.2.norm
        (fun k => ((dh k).mul (dc k)).mul (dη.pow k)) oU fun k b hb => ?_).differentiableAt
        (oU.mem_nhds bU)
      have := norm_gCoef_le (hU hb).1.1.le r2 k
      show ‖harm (α b) k * gCoef (α b) k * η b ^ k‖ ≤ _
      rw [norm_mul, norm_mul, norm_mul, norm_mul, nR, norm_pow]
      exact mul_le_mul (mul_le_mul this.2 this.1 (norm_nonneg _) (norm_nonneg _))
        (pow_le_pow_left₀ (norm_nonneg _) (hU hb).1.2.le k) (by positivity) (by positivity)
  exact ⟨fun b hb => (key b hb).1.differentiableWithinAt,
    fun b hb => (key b hb).2.differentiableWithinAt⟩

end QOU.QCalculus.GaroufalidisWheelerFigureEight
