import QOU.Transcendental.FccMadelung.FillingFirstMoment
import QOU.Transcendental.FccMadelung.FillingInvSum
import QOU.Transcendental.FccMadelung.CloudMeanDistance
import QOU.Transcendental.Nuclear.FccBallSiteSumBound

/-!
# The smeared first moment is `(π/4)ρ² + o(ρ²)`

Each site smeared into its cube cross `μ` (centred, second moment `I/4`) has mean distance
`|a| + 1/(4|a|) + O(|a|⁻²)` from the origin (`cloud_mean_distance`). Summed over a ball filling, the
`|a|` terms give `ρ|P| − πρ⁴/6 + o(ρ²)` (`filling_first_moment`) and the `1/(4|a|)` terms give
`πρ²/4 + o(ρ²)` (`filling_inv_sum`); the `O(|a|⁻²)` terms sum to `o(ρ²)`.

Archimedean step: T3 cross_first_moment
-/

open MeasureTheory Set Real
open QOU.Nuclear.FccBallCoulombLimit QOU.Nuclear.FccBallCoulombLimit.CrossMeasure

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **Smeared first moment:** `Σ_{a∈P} ∫ ‖a + y‖ dμ(y) − ρ|P| + πρ⁴/6 = πρ²/4 + o(ρ²)`. -/
theorem cross_first_moment (ε : ℝ) (hε : 0 < ε) : ∃ N₀ : ℝ, ∀ P : Finset Site,
    (∀ x ∈ P, IsFcc x) → ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) →
    (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    ∀ ρ : ℝ, 0 < ρ → 2 * π * ρ ^ 3 = 3 * P.card →
    |∑ a ∈ P, ∫ y, ‖SiteSum.ι a + y‖ ∂crossMeasure - ρ * P.card + π * ρ ^ 4 / 6 - π / 4 * ρ ^ 2|
      ≤ ε * ρ ^ 2 := by
  have cross_moments : (∀ v : E3, ∫ x, @inner ℝ E3 _ v x ∂crossMeasure = 0) ∧ (∀ v : E3, ∫ x, (@inner ℝ E3 _ v x) ^ 2 ∂crossMeasure = 1 / 4 * ‖v‖ ^ 2) ∧ ∫ x, ‖x‖ ^ 2 ∂crossMeasure = 3 * (1 / 4) := by
    have integral_cube_prod : ∀ (c : Fin 3 → ℝ) (f : Fin 3 → ℝ → ℝ), ∫ x in unitCube c, ∏ i, f i (x i) = ∏ i, ∫ t in (c i - 1 / 2)..(c i + 1 / 2), f i t := by
      intro c f
      have hmp := EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 3)
      have h := hmp.setIntegral_preimage_emb (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm.measurableEmbedding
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
      exact (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm.measurable (MeasurableSet.univ_pi fun _ => measurableSet_Ico)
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
    exact ⟨cross_inner, cross_inner_sq, cross_norm_sq⟩
  have iota_norm : ∀ (a : Site), ‖SiteSum.ι a‖ = √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) := by
    intro a
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_three]
    simp [SiteSum.ι, crossCentre, coord, sq_abs]
  have cross_shift_le : ∀ (a : E3), |∫ y, ‖a + y‖ ∂crossMeasure - ‖a‖| ≤ 2 := by
    intro a
    have hsupp := (crossMeasure_facts).1
    have hint : ∀ f : E3 → ℝ, Continuous f → Integrable f crossMeasure := by
      intro f hf
      obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : E3) 2).exists_bound_of_continuousOn hf.continuousOn
      refine Integrable.of_bound hf.aestronglyMeasurable C ?_
      filter_upwards [hsupp] with x hx
      exact hC x (by simpa using hx)
    have e : ∫ y, ‖a + y‖ ∂crossMeasure - ‖a‖ = ∫ y, (‖a + y‖ - ‖a‖) ∂crossMeasure := by
      rw [integral_sub (hint _ (by fun_prop)) (integrable_const _), integral_const]
      simp
    rw [e]
    have := norm_integral_le_of_norm_le_const (μ := crossMeasure) (C := 2)
      (f := fun y => ‖a + y‖ - ‖a‖) (by
        filter_upwards [hsupp] with y hy
        rw [Real.norm_eq_abs]
        have h1 := norm_add_le a y
        have h2 : ‖a‖ ≤ ‖a + y‖ + ‖y‖ := by
          have := norm_sub_le (a + y) y; simpa using this
        rw [abs_le]; constructor <;> linarith)
    simpa [Real.norm_eq_abs] using this
  have card_small : ∀ (P : Finset Site) (T : ℝ), ((P.filter (fun a : Site => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) < T)).card : ℝ) ≤ (2 * ⌈T⌉₊ + 1) ^ 3 := by
    intro P T
    set K := ⌈T⌉₊
    have hsub : P.filter (fun a : Site => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) < T) ⊆
        Finset.Icc (-(K : ℤ)) K ×ˢ (Finset.Icc (-(K : ℤ)) K ×ˢ Finset.Icc (-(K : ℤ)) K) := by
      intro p hp
      rw [Finset.mem_filter] at hp
      have hT : √((p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2) ≤ K :=
        hp.2.le.trans (Nat.le_ceil T)
      have hc : ∀ c : ℤ, (c : ℝ) ^ 2 ≤ (p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2 →
          c ∈ Finset.Icc (-(K : ℤ)) K := by
        intro c hc
        have h1 : |(c : ℝ)| ≤ K := (Real.abs_le_sqrt hc).trans hT
        have h2 := abs_le.1 h1
        rw [Finset.mem_Icc]
        exact ⟨by exact_mod_cast (by linarith : (-(K : ℝ)) ≤ c), by exact_mod_cast h2.2⟩
      simp only [Finset.mem_product]
      exact ⟨hc _ (by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]),
        hc _ (by nlinarith [sq_nonneg (p.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]),
        hc _ (by nlinarith [sq_nonneg (p.1 : ℝ), sq_nonneg (p.2.1 : ℝ)])⟩
    have := Finset.card_le_card hsub
    rw [Finset.card_product, Finset.card_product, Int.card_Icc] at this
    have e : ((K : ℤ) + 1 - -(K : ℤ)).toNat = 2 * K + 1 := by omega
    rw [e] at this
    have : ((P.filter (fun a : Site => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) < T)).card : ℝ)
        ≤ (((2 * K + 1) * ((2 * K + 1) * (2 * K + 1)) : ℕ) : ℝ) := by exact_mod_cast this
    push_cast at this
    linarith [show ((2 * (K : ℝ) + 1) * ((2 * K + 1) * (2 * K + 1))) = (2 * K + 1) ^ 3 by ring]
  obtain ⟨hm1, hm2, hm3⟩ := cross_moments
  have hsupp := (crossMeasure_facts).1
  obtain ⟨N₁, hN₁⟩ := filling_first_moment (ε / 4) (by linarith)
  obtain ⟨N₂, hN₂⟩ := filling_inv_sum (ε / 4) (by linarith)
  obtain ⟨N₃, hN₃⟩ := filling_radius (1 / 2) (by norm_num)
  set T := max 4 (130 * 16 * (4 + ε) / ε) with hT
  have hT4 : 4 ≤ T := le_max_left _ _
  have hTε : 130 * 16 * (4 + ε) / ε ≤ T := le_max_right _ _
  set C := ((2 * ⌈T⌉₊ + 1 : ℕ) : ℝ) ^ 3 with hC
  have hC0 : 0 ≤ C := by positivity
  set ρs := max (24 * C / ε + 1) (16 / ε + 1) + 1 with hρs
  refine ⟨max (max N₁ N₂) (max N₃ ((2 * ρs + 1) ^ 2)), fun P hF N hle hlt hN ρ hρ hcard => ?_⟩
  have hNN₁ : N₁ ≤ (N : ℝ) := (le_max_left _ _).trans ((le_max_left _ _).trans hN)
  have hNN₂ : N₂ ≤ (N : ℝ) := (le_max_right _ _).trans ((le_max_left _ _).trans hN)
  have hNN₃ : N₃ ≤ (N : ℝ) := (le_max_left _ _).trans ((le_max_right _ _).trans hN)
  have hNρs : (2 * ρs + 1) ^ 2 ≤ (N : ℝ) := (le_max_right _ _).trans ((le_max_right _ _).trans hN)
  have hρs1 : 24 * C / ε + 1 ≤ max (24 * C / ε + 1) (16 / ε + 1) := le_max_left _ _
  have hρs2 : 16 / ε + 1 ≤ max (24 * C / ε + 1) (16 / ε + 1) := le_max_right _ _
  have h24 : 0 ≤ 24 * C / ε := by positivity
  have h16 : 0 ≤ 16 / ε := by positivity
  set R := √(N : ℝ) with hRdef
  have hRρs : 2 * ρs + 1 ≤ R := Real.le_sqrt_of_sq_le hNρs
  have hN0 : (0 : ℝ) ≤ N := le_trans (sq_nonneg _) hNρs
  have hRsq : R ^ 2 = N := Real.sq_sqrt hN0
  have hd := hN₃ P hF N hle hlt hNN₃ ρ hρ hcard
  rw [← hRdef] at hd
  have hdd := abs_le.1 hd
  have hρbig : ρs ≤ ρ := by linarith
  have hρ1 : 1 ≤ ρ := by linarith
  have hRρ : R ≤ 2 * ρ := by linarith
  have hN4 : (N : ℝ) ≤ 4 * ρ ^ 2 := by
    rw [← hRsq]
    have := pow_le_pow_left₀ (Real.sqrt_nonneg _) hRρ 2
    linarith [show (2 * ρ) ^ 2 = 4 * ρ ^ 2 by ring]
  set g : Site → ℝ := fun a => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) with hg
  have hιg : ∀ a, ‖SiteSum.ι a‖ = g a := fun a => iota_norm a
  set D : Site → ℝ := fun a => ∫ y, ‖SiteSum.ι a + y‖ ∂crossMeasure - g a with hD
  set J : Site → ℝ := fun a => if a ≠ 0 then 1 / g a else 0 with hJ
  have h1 := hN₁ P hF N hle hlt hNN₁ ρ hρ hcard
  have h3 := hN₂ P hF N hle hlt hNN₂
  -- the sum over `P` of `1/g` with `0` dropped
  have hJsum : ∑ a ∈ P, J a = ∑ a ∈ P.filter (fun a : Site => a ≠ 0), 1 / g a := by
    rw [Finset.sum_filter]
  -- per-site bounds
  have hsmall : ∀ a, |D a - J a / 4| ≤ 3 := by
    intro a
    have h := cross_shift_le (SiteSum.ι a)
    rw [hιg] at h
    have hJ1 : |J a| ≤ 1 := by
      simp only [hJ]
      split_ifs with ha
      · have hg1 : 1 ≤ g a := by
          have hns : (1 : ℤ) ≤ normSq a := by
            obtain ⟨x, y, z⟩ := a
            simp only [normSq]
            by_contra hc
            push_neg at hc
            have hx : x = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
            have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
            have hz : z = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
            exact ha (by simp [hx, hy, hz])
          have : (1 : ℝ) ≤ ((normSq a : ℤ) : ℝ) := by exact_mod_cast hns
          simp only [normSq] at this; push_cast at this
          rw [hg]; simp only
          rw [show (1 : ℝ) = √1 from Real.sqrt_one.symm]
          exact Real.sqrt_le_sqrt this
        rw [abs_of_pos (by positivity)]
        exact (div_le_one (by linarith)).2 hg1
      · simp
    have := abs_sub (D a) (J a / 4)
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)] at this
    simp only [hD] at this ⊢
    linarith
  have hbig : ∀ a, T ≤ g a → |D a - J a / 4| ≤ 130 / T * (1 / g a) := by
    intro a ha
    have hg4 : 4 ≤ g a := hT4.trans ha
    have ha0 : a ≠ 0 := by
      rintro rfl; simp [hg] at hg4; linarith
    have h := cloud_mean_distance crossMeasure hsupp (1 / 4) hm1 hm2 hm3 (SiteSum.ι a)
      (by rw [hιg]; exact hg4)
    rw [hιg] at h
    have hJa : J a = 1 / g a := by simp [hJ, ha0]
    have hgp : 0 < g a := by linarith
    have e : D a - J a / 4 = ∫ y, ‖SiteSum.ι a + y‖ ∂crossMeasure - g a - 1 / 4 / g a := by
      rw [hJa]; simp only [hD]; ring
    rw [e]
    refine h.trans ?_
    rw [div_mul_div_comm, mul_one, div_le_div_iff₀ (by positivity) (by positivity)]
    have : T * g a ≤ g a * g a := mul_le_mul_of_nonneg_right ha hgp.le
    nlinarith
  -- the split sum
  have hsplit : |∑ a ∈ P, (D a - J a / 4)| ≤ 3 * C + 130 / T * ∑ a ∈ P.filter (fun a : Site => a ≠ 0), 1 / g a := by
    rw [← Finset.sum_filter_add_sum_filter_not P (fun a => g a < T)]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      refine (Finset.sum_le_sum fun a _ => hsmall a).trans ?_
      rw [Finset.sum_const, nsmul_eq_mul]
      have hc : ((P.filter (fun a => g a < T)).card : ℝ) ≤ C := by
        have := card_small P T; rw [hC]; push_cast; exact this
      nlinarith
    · refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      refine (Finset.sum_le_sum fun a ha => hbig a (not_lt.1 (Finset.mem_filter.1 ha).2)).trans ?_
      rw [← Finset.mul_sum]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      refine Finset.sum_le_sum_of_subset_of_nonneg ?_ fun a _ _ => ?_
      · intro a ha
        rw [Finset.mem_filter] at ha ⊢
        refine ⟨ha.1, ?_⟩
        rintro rfl
        have := ha.2; simp [hg] at this; linarith
      · have := Real.sqrt_nonneg ((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2)
        positivity
  -- assemble
  set I := ∑ a ∈ P.filter (fun a : Site => a ≠ 0), 1 / g a with hI
  have hsumD : ∑ a ∈ P, ∫ y, ‖SiteSum.ι a + y‖ ∂crossMeasure =
      ∑ a ∈ P, g a + (∑ a ∈ P, (D a - J a / 4) + I / 4) := by
    rw [← hJsum, Finset.sum_div, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    simp only [hD]; ring
  rw [hsumD]
  have h3' : |I - π * N| ≤ ε / 4 * N := h3
  have hIub : I ≤ (π + ε / 4) * N := by
    have := (abs_le.1 h3').2; nlinarith
  have hpi4 := Real.pi_le_four
  have hpi2 := Real.two_le_pi
  have hTb : 130 / T * I ≤ ε / 4 * ρ ^ 2 := by
    have hTpos : 0 < T := by linarith
    have hI0 : 0 ≤ I := by
      refine Finset.sum_nonneg fun a _ => ?_
      have := Real.sqrt_nonneg ((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2)
      positivity
    have hk : 130 / T * ((4 + ε) * (4 * ρ ^ 2)) ≤ ε / 4 * ρ ^ 2 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hTpos]
      have : 130 * 16 * (4 + ε) ≤ T * ε := by
        rw [div_le_iff₀ hε] at hTε; linarith
      nlinarith [sq_nonneg ρ]
    have hI4 : I ≤ (4 + ε) * (4 * ρ ^ 2) := by
      have : (π + ε / 4) * N ≤ (4 + ε) * N := mul_le_mul_of_nonneg_right (by linarith) hN0
      have h2 : (4 + ε) * (N : ℝ) ≤ (4 + ε) * (4 * ρ ^ 2) := mul_le_mul_of_nonneg_left hN4 (by linarith)
      linarith
    calc 130 / T * I ≤ 130 / T * ((4 + ε) * (4 * ρ ^ 2)) :=
          mul_le_mul_of_nonneg_left hI4 (by positivity)
      _ ≤ _ := hk
  have hNρ : |(N : ℝ) - ρ ^ 2| ≤ 2 * ρ := by
    rw [← hRsq, show R ^ 2 - ρ ^ 2 = (R - ρ) * (R + ρ) by ring, abs_mul,
      abs_of_nonneg (by linarith : (0 : ℝ) ≤ R + ρ)]
    have : |R - ρ| ≤ 1 / 2 := by rw [abs_sub_comm]; exact hd
    nlinarith [abs_nonneg (R - ρ)]
  have hCb : 3 * C ≤ ε / 8 * ρ ^ 2 := by
    have : 24 * C / ε ≤ ρ := by linarith
    rw [div_le_iff₀ hε] at this
    nlinarith
  have hρb : 2 * ρ ≤ ε / 8 * ρ ^ 2 := by
    have : 16 / ε ≤ ρ := by linarith
    rw [div_le_iff₀ hε] at this
    nlinarith
  have key : ∑ a ∈ P, g a + (∑ a ∈ P, (D a - J a / 4) + I / 4) - ρ * P.card + π * ρ ^ 4 / 6 -
      π / 4 * ρ ^ 2 = (∑ a ∈ P, g a - ρ * P.card + π * ρ ^ 4 / 6) + ∑ a ∈ P, (D a - J a / 4) +
      (I - π * N) / 4 + π / 4 * (N - ρ ^ 2) := by ring
  rw [key]
  have e4 : |π / 4 * ((N : ℝ) - ρ ^ 2)| ≤ 2 * ρ := by
    rw [abs_mul, abs_of_pos (by positivity)]
    nlinarith [abs_nonneg ((N : ℝ) - ρ ^ 2)]
  have e3 : |(I - π * N) / 4| ≤ ε / 4 * ρ ^ 2 := by
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4), div_le_iff₀ (by norm_num)]
    nlinarith
  calc _ ≤ |∑ a ∈ P, g a - ρ * P.card + π * ρ ^ 4 / 6| + |∑ a ∈ P, (D a - J a / 4)| +
        |(I - π * N) / 4| + |π / 4 * ((N : ℝ) - ρ ^ 2)| := by
        refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
        refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
        exact abs_add_le _ _
    _ ≤ ε / 4 * ρ ^ 2 + (3 * C + 130 / T * I) + ε / 4 * ρ ^ 2 + 2 * ρ := by
        gcongr
    _ ≤ ε * ρ ^ 2 := by linarith

end QOU.FccMadelung
