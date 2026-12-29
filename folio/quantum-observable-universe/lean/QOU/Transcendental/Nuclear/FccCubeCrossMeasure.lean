import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.FccCubeCross
import QOU.Transcendental.Nuclear.FccPairMultipole

/-!
# The cube cross as a probability measure on ℝ³

Measure layer of step 3 of bean qou-ver3 (block `prop:fcc-site-sum-ball-limit`). The weights of
`QOU.Nuclear.FccBallCoulombLimit.crossW` are put on half-open unit cubes of `ℝ³`
(`unitCube`, which tile space exactly), giving `crossMeasure`.

* `crossMeasure_facts` (proved): the cube cross is a probability measure on the ball of radius `2`;
  it integrates a continuous function as the weighted sum of its unit-cube integrals; and two copies
  at separation `z`, `|z| ≥ 32`, interact as points up to `276·4⁴/|z|⁵`. The last part is
  `QOU.Nuclear.FccBallCoulombLimit.Multipole.pair_multipole` with `ρ₀ = 2` and `m = 1/4`, the second
  moment being computed from the unit-cube moments `∫ xᵢ = cᵢ`, `∫ xᵢxⱼ = cᵢcⱼ + δᵢⱼ/12`.

No measured value appears.

Archimedean step: T3 crossMeasure_facts
-/

open MeasureTheory Set Real

namespace QOU.Nuclear.FccBallCoulombLimit.CrossMeasure

open QOU.Nuclear.FccBallCoulombLimit

abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The half-open unit cube centred at `c`. -/
def unitCube (c : Fin 3 → ℝ) : Set E3 :=
  (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm ⁻¹' (Set.univ.pi fun i => Ico (c i - 1 / 2) (c i + 1 / 2))

/-- Centre of the unit cube at offset `d`. -/
def crossCentre (d : Site) : Fin 3 → ℝ := fun i => (coord d i : ℝ)

/-- **The cube cross as a measure**: weight `crossW d / 12` on the unit cube at offset `d`. -/
noncomputable def crossMeasure : Measure E3 :=
  ∑ d ∈ crossSupport, ENNReal.ofReal ((crossW d : ℝ) / 12) • volume.restrict (unitCube (crossCentre d))

instance : IsProbabilityMeasure crossMeasure := ⟨by
  have volume_unitCube : ∀ c : Fin 3 → ℝ, volume (unitCube c) = 1 := by
    intro c
    rw [unitCube, (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 3)).measure_preimage
      (MeasurableSet.univ_pi fun _ => measurableSet_Ico).nullMeasurableSet, volume_pi_pi]
    simp [show (2⁻¹ + 2⁻¹ : ℝ) = 1 by norm_num]
  rw [crossMeasure, Measure.finset_sum_apply]
  simp only [Measure.smul_apply, Measure.restrict_apply MeasurableSet.univ, Set.univ_inter,
    volume_unitCube, smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun d _ => by
    have : (0 : ℤ) ≤ crossW d := by unfold crossW; split_ifs <;> norm_num
    positivity)]
  have : ∑ d ∈ crossSupport, (crossW d : ℝ) / 12 = 1 := by
    rw [← Finset.sum_div, ← Int.cast_sum, cross_mass]; norm_num
  rw [this, ENNReal.ofReal_one]⟩

/-- **The cube cross as a probability measure.** It lives on the ball of radius `2`, integrates a
continuous function as the weighted sum of its unit-cube integrals, is centred, has second moment
`(1/4)·I`, and two copies at separation `z`, `|z| ≥ 32`, interact as points up to
`276·4⁴/|z|⁵`. -/
theorem crossMeasure_facts :
    (∀ᵐ x ∂crossMeasure, ‖x‖ ≤ 2) ∧
    (∀ g : E3 → ℝ, Continuous g → ∫ x, g x ∂crossMeasure =
      ∑ d ∈ crossSupport, (crossW d : ℝ) / 12 * ∫ x in unitCube (crossCentre d), g x) ∧
    (∀ z : E3, 32 ≤ ‖z‖ →
      |∫ p, 1 / ‖z + (p.1 - p.2)‖ ∂(crossMeasure.prod crossMeasure) - 1 / ‖z‖| ≤
        276 * (2 * 2) ^ 4 / ‖z‖ ^ 5) := by
  have integral_cube_prod : ∀ (c : Fin 3 → ℝ) (f : Fin 3 → ℝ → ℝ), ∫ x in unitCube c, ∏ i, f i (x i) = ∏ i, ∫ t in (c i - 1 / 2)..(c i + 1 / 2), f i t := by
    intro c f
    have hmp := EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 3)
    have h := hmp.setIntegral_preimage_emb ((MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm).measurableEmbedding
      (fun y : Fin 3 → ℝ => ∏ i, f i (y i)) (Set.univ.pi fun i => Ico (c i - 1 / 2) (c i + 1 / 2))
    rw [unitCube]
    refine h.trans ?_
    rw [volume_pi, Measure.restrict_pi_pi, integral_fintype_prod_eq_prod]
    congr 1; ext i
    rw [intervalIntegral.integral_of_le (by linarith), integral_Ioc_eq_integral_Ioo,
      ← integral_Ico_eq_integral_Ioo]
  have cube_m0 : ∀ (c : Fin 3 → ℝ), ∫ _x in unitCube c, (1 : ℝ) = 1 := by
    intro c
    have := integral_cube_prod c (fun _ _ => (1:ℝ))
    simp only [Finset.prod_const_one, intervalIntegral.integral_const, smul_eq_mul, mul_one] at this
    rw [this]; simp; norm_num
  have cube_m1 : ∀ (c : Fin 3 → ℝ) (i : Fin 3), ∫ x in unitCube c, x i = c i := by
    intro c i
    have := integral_cube_prod c (fun k t => if k = i then t else 1)
    simp only [Finset.prod_ite_eq', Finset.mem_univ, if_true] at this
    rw [this, Fin.prod_univ_three]
    fin_cases i <;> simp [integral_id] <;> ring
  have cube_m2 : ∀ (c : Fin 3 → ℝ) (i j : Fin 3), ∫ x in unitCube c, x i * x j = c i * c j + if i = j then 1 / 12 else 0 := by
    intro c i j
    have := integral_cube_prod c (fun k t => (if k = i then t else 1) * (if k = j then t else 1))
    fin_cases i <;> fin_cases j <;>
      simp [Fin.prod_univ_three, integral_id, integral_pow, ← pow_two] at this ⊢ <;>
      first | (rw [this]; ring) | ((conv_lhs => arg 2; ext x; rw [mul_comm]); rw [this]; ring)
  have volume_unitCube : ∀ (c : Fin 3 → ℝ), volume (unitCube c) = 1 := by
    intro c
    rw [unitCube, (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 3)).measure_preimage
      (MeasurableSet.univ_pi fun _ => measurableSet_Ico).nullMeasurableSet, volume_pi_pi]
    simp [show (2⁻¹ + 2⁻¹ : ℝ) = 1 by norm_num]
  have measurableSet_unitCube : ∀ (c : Fin 3 → ℝ), MeasurableSet (unitCube c) := by
    intro c
    exact ((MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm).measurable (MeasurableSet.univ_pi fun _ => measurableSet_Ico)
  have norm_sq_le_of_mem_unitCube : ∀ (c : Fin 3 → ℝ) (x : E3) (hx : x ∈ unitCube c), ‖x‖ ^ 2 ≤ (|c 0| + 1 / 2) ^ 2 + (|c 1| + 1 / 2) ^ 2 + (|c 2| + 1 / 2) ^ 2 := by
    intro c x hx
    simp only [unitCube, mem_preimage, Set.mem_univ_pi, mem_Ico] at hx
    have hb : ∀ i, |x i| ≤ |c i| + 1 / 2 := by
      intro i
      have := hx i
      change c i - 1 / 2 ≤ x i ∧ x i < c i + 1 / 2 at this
      rw [abs_le]; constructor <;> cases abs_cases (c i) <;> linarith [this.1, this.2]
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => by positivity),
      Fin.sum_univ_three]
    simp only [Real.norm_eq_abs, sq_abs]
    have hq : ∀ i, x i ^ 2 ≤ (|c i| + 1 / 2) ^ 2 := fun i => by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) (hb i) 2
    linarith [hq 0, hq 1, hq 2]
  have inner_E3 : ∀ (v x : E3), @inner ℝ E3 _ v x = v 0 * x 0 + v 1 * x 1 + v 2 * x 2 := by
    intro v x
    simp [PiLp.inner_apply, Fin.sum_univ_three]; ring
  have norm_sq_E3 : ∀ (x : E3), ‖x‖ ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
    intro x
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => by positivity),
      Fin.sum_univ_three]
    simp [Real.norm_eq_abs, sq_abs]
  have unitCube_subset_ball : ∀ (c : Fin 3 → ℝ), unitCube c ⊆ Metric.closedBall 0 (|c 0| + |c 1| + |c 2| + 3 / 2) := by
    intro c
    intro x hx
    have h := norm_sq_le_of_mem_unitCube c x hx
    rw [Metric.mem_closedBall, dist_zero_right]
    have h0 : 0 ≤ |c 0| + |c 1| + |c 2| + 3 / 2 := by positivity
    nlinarith [norm_nonneg x, abs_nonneg (c 0), abs_nonneg (c 1), abs_nonneg (c 2)]
  have integrableOn_unitCube : ∀ (c : Fin 3 → ℝ) (g : E3 → ℝ) (hg : Continuous g), IntegrableOn g (unitCube c) := by
    intro c g hg
    exact (hg.continuousOn.integrableOn_compact (isCompact_closedBall _ _)).mono_set (unitCube_subset_ball c)
  have integral_crossMeasure : ∀ (g : E3 → ℝ) (hg : Continuous g), ∫ x, g x ∂crossMeasure = ∑ d ∈ crossSupport, (crossW d : ℝ) / 12 * ∫ x in unitCube (crossCentre d), g x := by
    intro g hg
    rw [crossMeasure, integral_finset_sum_measure]
    · refine Finset.sum_congr rfl fun d hd => ?_
      rw [integral_smul_measure, ENNReal.toReal_ofReal, smul_eq_mul]
      have : (0 : ℤ) ≤ crossW d := by unfold crossW; split_ifs <;> norm_num
      positivity
    · intro d _
      exact (integrableOn_unitCube _ g hg).smul_measure ENNReal.ofReal_ne_top
  have inner_E3_sum : ∀ (v x : E3), @inner ℝ E3 _ v x = ∑ i, v i * x i := by
    intro v x
    rw [inner_E3, Fin.sum_univ_three]
  have cube_inner : ∀ (c : Fin 3 → ℝ) (v : E3), ∫ x in unitCube c, @inner ℝ E3 _ v x = ∑ i, v i * c i := by
    intro c v
    simp_rw [inner_E3_sum]
    rw [integral_finset_sum _ fun i _ => (integrableOn_unitCube c _ (by fun_prop))]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_const_mul, cube_m1]
  have cube_inner_sq : ∀ (c : Fin 3 → ℝ) (v : E3), ∫ x in unitCube c, (@inner ℝ E3 _ v x) ^ 2 = (∑ i, v i * c i) ^ 2 + (∑ i, v i ^ 2) / 12 := by
    intro c v
    have e : ∀ x : E3, (@inner ℝ E3 _ v x) ^ 2 = ∑ i, ∑ j, v i * v j * (x i * x j) := by
      intro x; rw [inner_E3_sum, sq, Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_; ring
    simp_rw [e]
    rw [integral_finset_sum _ fun i _ => integrable_finset_sum _ fun j _ =>
      (integrableOn_unitCube c _ (by fun_prop))]
    have hij : ∀ i, ∫ x in unitCube c, ∑ j, v i * v j * (x i * x j) =
        ∑ j, v i * v j * (c i * c j + if i = j then 1 / 12 else 0) := by
      intro i
      rw [integral_finset_sum _ fun j _ =>
        integrableOn_unitCube c (fun x : E3 => v i * v j * (x i * x j)) (by fun_prop)]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [integral_const_mul, cube_m2]
    rw [Finset.sum_congr rfl fun i _ => hij i]
    simp [Fin.sum_univ_three]; ring
  have cube_norm_sq : ∀ (c : Fin 3 → ℝ), ∫ x in unitCube c, ‖x‖ ^ 2 = c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2 + 1 / 4 := by
    intro c
    have e : ∀ x : E3, ‖x‖ ^ 2 = ∑ i, x i * x i := by
      intro x; rw [norm_sq_E3, Fin.sum_univ_three]; ring
    simp_rw [e]
    rw [integral_finset_sum _ fun i _ =>
      integrableOn_unitCube c (fun x : E3 => x i * x i) (by fun_prop)]
    simp only [cube_m2, if_true, Fin.sum_univ_three]; ring
  have cross_inner : ∀ (v : E3), ∫ x, @inner ℝ E3 _ v x ∂crossMeasure = 0 := by
    intro v
    rw [integral_crossMeasure _ (by fun_prop)]
    simp_rw [cube_inner]
    simp [crossSupport, crossW, crossCentre, coord, Finset.sum_insert, Fin.sum_univ_three]
  have cross_inner_sq : ∀ (v : E3), ∫ x, (@inner ℝ E3 _ v x) ^ 2 ∂crossMeasure = 1 / 4 * ‖v‖ ^ 2 := by
    intro v
    rw [integral_crossMeasure _ (by fun_prop), norm_sq_E3]
    simp_rw [cube_inner_sq]
    simp [crossSupport, crossW, crossCentre, coord, Finset.sum_insert, Fin.sum_univ_three]
    ring
  have cross_norm_sq : ∫ x, ‖x‖ ^ 2 ∂crossMeasure = 3 * (1 / 4) := by
    rw [integral_crossMeasure _ (by fun_prop)]
    simp_rw [cube_norm_sq]
    simp [crossSupport, crossW, crossCentre, coord, Finset.sum_insert]
    norm_num
  have cross_support : ∀ᵐ x ∂crossMeasure, ‖x‖ ≤ 2 := by
    rw [ae_iff, crossMeasure, Measure.finset_sum_apply]
    refine Finset.sum_eq_zero fun d hd => ?_
    rw [Measure.smul_apply, Measure.restrict_apply' (measurableSet_unitCube _)]
    have hsub : {x : E3 | ¬ ‖x‖ ≤ 2} ∩ unitCube (crossCentre d) = ∅ := by
      ext x
      simp only [Set.mem_inter_iff, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_and]
      intro _ hx
      have h := norm_sq_le_of_mem_unitCube _ x hx
      have hc : (|crossCentre d 0| + 1 / 2) ^ 2 + (|crossCentre d 1| + 1 / 2) ^ 2 +
          (|crossCentre d 2| + 1 / 2) ^ 2 ≤ 4 := by
        simp only [crossSupport, Finset.mem_insert, Finset.mem_singleton] at hd
        rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          norm_num [crossCentre, coord_zero, coord_one, coord_two]
      nlinarith [norm_nonneg x]
    rw [hsub]; simp
  refine ⟨cross_support, integral_crossMeasure, fun z hz => ?_⟩
  have := Multipole.pair_multipole (μ := crossMeasure) (ρ0 := 2) cross_support (1 / 4)
    (fun v => by rw [cross_inner])
    (fun v => by rw [cross_inner_sq])
    cross_norm_sq z (by linarith) (by linarith)
  exact this

end QOU.Nuclear.FccBallCoulombLimit.CrossMeasure
