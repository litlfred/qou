import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DivCorner
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralShell
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Cutting off a field near a vertex of a tetrahedron

Let the field `W` be `C¹` on the tetrahedron outside the vertex `0`, with `|W| ≤ C s^(-2 + δ)`, where `s` is the sum of the coordinates and
`0 < δ ≤ 2`. Multiply `W` by a function `χ` of `s / ε` that vanishes near `0`. Then `div (χ W)` differs from `χ div W` by a function whose
integral is at most a constant times `ε ^ δ`.

Archimedean step: T3 cutoff_remainder
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set Filter Topology

/-- The cut-off: `0` where the sum of the coordinates is at most `ε`, and `1` where it is at least `2 ε`. -/
noncomputable def vertexCutoff (ε : ℝ) (q : Fin 3 → ℝ) : ℝ := Real.smoothTransition ((∑ j, q j) / ε - 1)

/-- **The remainder of the cut-off.** -/
theorem cutoff_remainder {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 \ {0} ⊆ U)
    (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) U) {C δ : ℝ} (hδ2 : δ ≤ 2)
    (hC : ∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖W q i‖ ≤ C * (∑ j, q j) ^ (-2 + δ : ℝ)) (hd : IntegrableOn (div W) (corner ℝ 3)) :
    ∃ K : ℝ, ∀ ε : ℝ, 0 < ε → ‖(∫ q in corner ℝ 3, div (fun q i => (vertexCutoff ε q : ℂ) * W q i) q) - ∫ q in corner ℝ 3, (vertexCutoff ε q : ℂ) * div W q‖ ≤
      K * ε ^ δ := by
  let ρ := Real.smoothTransition
  have hm : ∀ n, MeasurableSet (corner ℝ n) := fun n => (isCompact_corner n).isClosed.measurableSet
  let σ : (Fin 3 → ℝ) → ℝ := fun q => ∑ j, q j
  have hσc : ContDiff ℝ 1 σ := ContDiff.sum fun j _ => contDiff_apply ℝ (fun _ : Fin 3 => ℝ) j
  have hpos : ∀ q ∈ corner ℝ 3, q ≠ 0 → 0 < σ q := fun q hq h0 =>
    lt_of_le_of_ne (Finset.sum_nonneg fun j _ => hq.1 j) fun e => h0 (funext fun j =>
      (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hq.1 j).1 e.symm j (Finset.mem_univ j))
  have hd0 : ∀ t, t ∉ Icc (0 : ℝ) 1 → deriv ρ t = 0 := fun t ht => by
    rw [mem_Icc, not_and_or, not_le, not_le] at ht
    rcases ht with ht | ht
    · have e : ρ =ᶠ[𝓝 t] fun _ => 0 := (gt_mem_nhds ht).mono fun s hs => Real.smoothTransition.zero_of_nonpos (le_of_lt hs)
      rw [e.deriv_eq, deriv_const]
    · have e : ρ =ᶠ[𝓝 t] fun _ => 1 := (lt_mem_nhds ht).mono fun s hs => Real.smoothTransition.one_of_one_le (le_of_lt hs)
      rw [e.deriv_eq, deriv_const]
  -- the bound of the derivative of the cut-off
  obtain ⟨M, hM⟩ : ∃ M, ∀ t, ‖deriv ρ t‖ ≤ M := by
    have hc : Continuous (deriv ρ) := (Real.smoothTransition.contDiff (n := 1)).continuous_deriv le_rfl
    obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) hc.continuousOn
    refine ⟨max M 0, fun t => ?_⟩
    by_cases ht : t ∈ Icc (0 : ℝ) 1
    · exact (hM t ht).trans (le_max_left _ _)
    · rw [hd0 t ht, norm_zero]; exact le_max_right _ _
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0)
  refine ⟨24 * M * |C|, fun ε hε => ?_⟩
  let χ : (Fin 3 → ℝ) → ℝ := vertexCutoff ε
  have hχ : ContDiff ℝ 1 χ := Real.smoothTransition.contDiff.comp ((hσc.div_const _).sub contDiff_const)
  have χb : ∀ q, ‖(χ q : ℂ)‖ ≤ 1 := fun q => by
    show ‖((vertexCutoff ε q : ℝ) : ℂ)‖ ≤ 1
    rw [vertexCutoff, Complex.norm_real, Real.norm_of_nonneg (Real.smoothTransition.nonneg _)]; exact Real.smoothTransition.le_one _
  have χ0 : ∀ q, σ q ≤ ε → χ q = 0 := fun q h => Real.smoothTransition.zero_of_nonpos (by
    rw [sub_nonpos, div_le_one hε]; exact h)
  have hdχ : ∀ q (i : Fin 3), fderiv ℝ (χ) q (Pi.single i 1) = deriv ρ (σ q / ε - 1) / ε := fun q i => by
    have a1 : HasFDerivAt σ (∑ j, ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) j) q :=
      HasFDerivAt.fun_sum fun j _ => hasFDerivAt_apply j q
    have a2 : HasDerivAt ρ (deriv ρ (σ q / ε - 1)) (σ q / ε - 1) :=
      ((Real.smoothTransition.contDiff (n := 1)).differentiable (by simp) _).hasDerivAt
    have a3 := a2.comp_hasFDerivAt q ((a1.mul_const (ε)⁻¹).sub_const 1)
    have a4 : fderiv ℝ (χ) q = _ := a3.fderiv
    rw [a4]
    simp [div_eq_mul_inv, Finset.sum_pi_single']
  let Wn : (Fin 3 → ℝ) → Fin 3 → ℂ := fun q i => (χ q : ℂ) * W q i
  have hWn : ∀ i, ContDiffOn ℝ 1 (fun q => Wn q i) (U ∪ {q | σ q < ε}) := fun i q hq => by
    by_cases hs : σ q < ε
    · have e : (fun q => Wn q i) =ᶠ[𝓝 q] fun _ => 0 := (hσc.continuous.continuousAt.eventually (gt_mem_nhds hs)).mono fun q' hq' => by
        simp only [Wn, χ0 q' (le_of_lt hq'), Complex.ofReal_zero, zero_mul]
      exact (contDiffAt_const.congr_of_eventuallyEq e).contDiffWithinAt
    · have hqU : q ∈ U := hq.resolve_right hs
      exact ((Complex.ofRealCLM.contDiff.comp (hχ)).contDiffAt.mul ((hW i).contDiffAt (hU.mem_nhds hqU))).contDiffWithinAt
  have hUn : IsOpen (U ∪ {q | σ q < ε}) := hU.union (isOpen_lt hσc.continuous continuous_const)
  have hSn : corner ℝ 3 ⊆ U ∪ {q | σ q < ε} := fun q hq => by
    by_cases h0 : q = 0
    · right; show σ q < ε; rw [h0]; simpa [σ] using hε
    · exact Or.inl (hS ⟨hq, h0⟩)
  have hdiv : ∀ q ∈ corner ℝ 3 \ {0}, div (Wn) q = (χ q : ℂ) * div W q + (deriv ρ (σ q / ε - 1) / ε : ℝ) * ∑ i, W q i := fun q hq => by
    simp only [div, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have a1 : HasFDerivAt (fun q => (χ q : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ (χ) q)) q :=
      Complex.ofRealCLM.hasFDerivAt.comp q (((hχ).differentiable one_ne_zero) q).hasFDerivAt
    have a2 := (((hW i).contDiffAt (hU.mem_nhds (hS hq))).differentiableAt one_ne_zero).hasFDerivAt
    have a3 : fderiv ℝ (fun q => Wn q i) q = _ := (a1.mul a2).fderiv
    rw [a3]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply, Complex.ofRealCLM_apply, hdχ,
      smul_eq_mul]
    ring
  let R : (Fin 3 → ℝ) → ℂ := fun q => div Wn q - (χ q : ℂ) * div W q
  have hdi : IntegrableOn (div (Wn)) (corner ℝ 3) := by
    refine integrable_finset_sum _ fun i _ => ?_
    exact ((((hWn i).continuousOn_fderiv_of_isOpen (hUn) le_rfl).clm_apply continuousOn_const).mono (hSn)).integrableOn_compact
      (isCompact_corner _)
  have hχd : IntegrableOn (fun q => (χ q : ℂ) * div W q) (corner ℝ 3) :=
    hd.norm.mono' ((Complex.continuous_ofReal.comp (hχ).continuous).aestronglyMeasurable.mul hd.aestronglyMeasurable)
      (Eventually.of_forall fun q => by rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) (χb _))
  show ‖(∫ q in corner ℝ 3, div Wn q) - ∫ q in corner ℝ 3, (χ q : ℂ) * div W q‖ ≤ _
  rw [← integral_sub hdi hχd]
  show ‖∫ q in corner ℝ 3, R q‖ ≤ _
  have hRe : ∀ q ∈ corner ℝ 3 \ {0}, R q = (deriv ρ (σ q / ε - 1) / ε : ℝ) * ∑ i, W q i := fun q hq => by
    simp only [R, hdiv q hq, add_sub_cancel_left]
  have hK : 0 ≤ M / ε * (3 * (|C| * ε ^ (-2 + δ))) :=
    mul_nonneg (div_nonneg hM0 hε.le) (mul_nonneg (by norm_num) (mul_nonneg (abs_nonneg C) (Real.rpow_nonneg hε.le _)))
  refine (norm_integral_near_vertex_le hε hK (fun q hq hs => ?_) fun q hq => ?_).trans (le_of_eq ?_)
  · rw [hRe q hq, hd0, zero_div, Complex.ofReal_zero, zero_mul]
    rw [mem_Icc, not_and_or]; right
    rw [not_le, lt_sub_iff_add_lt, lt_div_iff₀ hε]; linarith
  · rw [hRe q hq, norm_mul, Complex.norm_real, norm_div, Real.norm_of_nonneg hε.le]
    by_cases hs : ε ≤ σ q
    · refine mul_le_mul (div_le_div_of_nonneg_right (hM _) hε.le) ?_ (norm_nonneg _) (div_nonneg hM0 hε.le)
      refine (norm_sum_le _ _).trans ?_
      have : ∀ i ∈ Finset.univ, ‖W q i‖ ≤ |C| * ε ^ (-2 + δ) := fun i _ => (hC q hq i).trans
        (mul_le_mul (le_abs_self C) (Real.rpow_le_rpow_of_nonpos hε hs (by linarith)) (Real.rpow_nonneg (hε.le.trans hs) _) (abs_nonneg C))
      refine (Finset.sum_le_card_nsmul _ _ _ this).trans (le_of_eq ?_)
      simp
    · rw [hd0, norm_zero, zero_div, zero_mul]
      · exact hK
      · rw [mem_Icc, not_and_or]; left
        rw [not_le, sub_neg, div_lt_one hε]; exact not_le.1 hs
  · have e2 : ε ^ δ = ε ^ (-2 + δ) * ε ^ 2 := by
      rw [← Real.rpow_natCast ε 2, ← Real.rpow_add hε]; congr 1; push_cast; ring
    rw [e2]
    have := hε.ne'
    field_simp
    ring

end QOU.HyperbolicVolume.Neumann
