import QOU.Transcendental.FccMadelung.CrossFirstMoment
import QOU.Transcendental.FccMadelung.BulkTail
import QOU.Transcendental.FccMadelung.FillingRadius

/-!
# The FCC ball Coulomb sum to `O(A)` with its intrinsic constant

Under the premise `FccBallSurfaceEnergySmall` (the surface layer `h = f_P − ½·1_{B_ρ}` has
self-energy `o(A)`), for ball fillings with `A` sites and `2πρ³ = 3A`:
`Σ_{a≠b} 1/|a − b| = (6/5)A²/ρ − c·A + o(A)` with
`c = E_pair(0) + Σ_{w ≠ 0} (E_pair(w) − 1/|w|) + π/2`.

The smeared energy splits as `E(u,u) + 2E(h,u) + E(h,h)`, `u = ½·1_{B_ρ}`. `E(u,u) = (6/5)A²/ρ`.
The cross term is `−(2πρ/3)·∫h(|x| − ρ) + O(ρ²)` by the Taylor step of the ball potential at `ρ`,
and `∫h(|x| − ρ) = πρ²/4 + o(ρ²)` (`cross_first_moment`), so `2E(h,u) = −(π/2)A + o(A)`. The site
sum differs from the smeared energy by the self term `A·E_pair(0)` and the pair corrections
(`bulk_tail`). No measured value appears.

Archimedean step: T3 fccBall_madelung
-/

open MeasureTheory Set Real
open QOU.Nuclear.FccBallCoulombLimit QOU.Nuclear.FccBallCoulombLimit.SiteSum
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Nuclear.FccBallCoulombLimit.CrossMeasure

namespace QOU.FccMadelung

local notation "K3" => EuclideanSpace ℝ (Fin 3)

/-- **Premise: the surface layer has energy `o(A)`.** -/
class FccBallSurfaceEnergySmall : Prop where
  small : ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℝ, ∀ P : Finset Site, (∀ x ∈ P, IsFcc x) → ∀ N : ℤ,
    (∀ x ∈ P, normSq x ≤ N) → (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    ∀ ρ : ℝ, 0 < ρ → 2 * π * ρ ^ 3 = 3 * P.card →
    |E (fun x => fP P x - gB ρ x) (fun x => fP P x - gB ρ x)| ≤ ε * P.card

set_option maxHeartbeats 16000000 in
/-- **The FCC ball Coulomb sum with its intrinsic `O(A)` constant**, under the surface premise. -/
theorem fccBall_madelung [hprem : FccBallSurfaceEnergySmall] (ε : ℝ) (hε : 0 < ε) :
    ∃ N₀ : ℝ, ∀ P : Finset Site, (∀ x ∈ P, IsFcc x) → ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) →
    (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    ∀ ρ : ℝ, 0 < ρ → 2 * π * ρ ^ 3 = 3 * P.card →
    |pairSum (fun m : ℤ => 1 / √(m : ℝ)) P - 6 / 5 * (P.card : ℝ) ^ 2 / ρ +
      (Epair (ι 0) + ∑' w : Site, (if IsFcc w ∧ w ≠ 0 then Epair (ι w) - 1 / ‖ι w‖ else 0) + π / 2) *
        P.card| ≤ ε * P.card := by
  have ballPotential_le : ∀ (R r : ℝ) (hR : 0 < R) (_hr : 0 ≤ r), ballPotential R r ≤ 2 * π * R ^ 2 := by
    intro R r hR _hr
    unfold ballPotential
    have := Real.pi_pos
    split_ifs with h
    · nlinarith [sq_nonneg r]
    · have hr' : R < r := not_le.mp h
      rw [div_le_iff₀ (by linarith)]
      nlinarith [mul_pos (mul_pos this hR) hR]
  have ball_pot : ∀ (R : ℝ) (hR : 0 < R) (x : K3), IntegrableOn (fun y => 1 / ‖x - y‖) (Metric.ball (0 : K3) R) ∧ ∫ y in Metric.ball (0 : K3) R, 1 / ‖x - y‖ ≤ 2 * π * R ^ 2 := by
    intro R hR x
    obtain ⟨h1, h2⟩ := newton_ball R hR x
    exact ⟨h1, h2 ▸ ballPotential_le R ‖x‖ hR (norm_nonneg _)⟩
  have coulomb_pairing : ∀ (f g : K3 → ℝ) (hf : Integrable f) (hg : Measurable g) (S : Set K3) (hS : MeasurableSet S) (c V : ℝ) (hc : 0 ≤ c) (hgS : ∀ y, |g y| ≤ c * S.indicator 1 y) (hSint : ∀ x, IntegrableOn (fun y => 1 / ‖x - y‖) S) (hV : ∀ x, ∫ y in S, 1 / ‖x - y‖ ≤ V), Integrable (fun p : K3 × K3 => f p.1 * g p.2 / ‖p.1 - p.2‖) (volume.prod volume) ∧ |∫ p, f p.1 * g p.2 / ‖p.1 - p.2‖ ∂(volume.prod volume)| ≤ (∫ x, |f x|) * c * V := by
    intro f g hf hg S hS c V hc hgS hSint hV
    have hmeas : AEStronglyMeasurable (fun p : K3 × K3 => f p.1 * g p.2 / ‖p.1 - p.2‖)
        (volume.prod volume) :=
      by
        have e : (fun p : K3 × K3 => f p.1 * g p.2 / ‖p.1 - p.2‖) =
            fun p => (f p.1 * g p.2) * (‖p.1 - p.2‖)⁻¹ := by funext p; rw [div_eq_mul_inv]
        rw [e]
        exact ((hf.aestronglyMeasurable.comp_fst).mul (hg.comp measurable_snd).aestronglyMeasurable).mul
          ((measurable_norm.comp (measurable_fst.sub measurable_snd)).inv.aestronglyMeasurable)
    have hdom : ∀ x y, ‖f x * g y / ‖x - y‖‖ ≤ |f x| * c * (S.indicator (fun y => 1 / ‖x - y‖) y) := by
      intro x y
      rw [Real.norm_eq_abs, abs_div, abs_mul, abs_norm]
      by_cases hy : y ∈ S
      · have := hgS y; rw [Set.indicator_of_mem hy] at this ⊢
        simp only [Pi.one_apply, mul_one] at this
        rw [mul_one_div]
        exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left this (abs_nonneg _)) (norm_nonneg _)
      · have := hgS y; rw [Set.indicator_of_notMem hy] at this ⊢
        simp at this; simp [this]
    have hsec : ∀ x, Integrable (fun y => |f x| * c * S.indicator (fun y => 1 / ‖x - y‖) y) :=
      fun x => ((integrable_indicator_iff hS).mpr (hSint x)).const_mul _
    have hsecbd : ∀ x, ∫ y, |f x| * c * S.indicator (fun y => 1 / ‖x - y‖) y ≤ |f x| * c * V := by
      intro x
      rw [integral_const_mul, integral_indicator hS]
      exact mul_le_mul_of_nonneg_left (hV x) (by positivity)
    have hfib : ∀ x, Integrable (fun y => f x * g y / ‖x - y‖) :=
      fun x => (hsec x).mono' ((hg.const_mul (f x)).div (by fun_prop : Measurable fun y : K3 => ‖x - y‖)).aestronglyMeasurable (Filter.Eventually.of_forall (hdom x))
    have hfibbd : ∀ x, ∫ y, ‖f x * g y / ‖x - y‖‖ ≤ |f x| * c * V := fun x =>
      (integral_mono (hfib x).norm (hsec x) (hdom x)).trans (hsecbd x)
    have hint : Integrable (fun p : K3 × K3 => f p.1 * g p.2 / ‖p.1 - p.2‖) (volume.prod volume) := by
      refine (integrable_prod_iff hmeas).mpr ⟨Filter.Eventually.of_forall hfib, ?_⟩
      refine ((hf.abs.mul_const c).mul_const V).mono' hmeas.norm.integral_prod_right' ?_
      refine Filter.Eventually.of_forall fun x => ?_
      rw [Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun y => norm_nonneg _)]
      exact hfibbd x
    refine ⟨hint, ?_⟩
    calc |∫ p, f p.1 * g p.2 / ‖p.1 - p.2‖ ∂(volume.prod volume)|
        ≤ ∫ p, |f p.1 * g p.2 / ‖p.1 - p.2‖| ∂(volume.prod volume) := abs_integral_le_integral_abs
      _ = ∫ x, ∫ y, ‖f x * g y / ‖x - y‖‖ := by
          rw [integral_prod _ hint.abs]; rfl
      _ ≤ ∫ x, |f x| * c * V := integral_mono hint.abs.integral_prod_left
          ((hf.abs.mul_const c).mul_const V) hfibbd
      _ = (∫ x, |f x|) * c * V := by rw [integral_mul_const, integral_mul_const]
  have ballPotential_sub_le : ∀ (R1 R2 r : ℝ) (h1 : 0 < R1) (h12 : R1 ≤ R2) (_hr : 0 ≤ r), ballPotential R2 r - ballPotential R1 r ≤ 2 * π * (R2 ^ 2 - R1 ^ 2) := by
    intro R1 R2 r h1 h12 _hr
    have hπ := Real.pi_pos
    unfold ballPotential
    split_ifs with ha hb hb
    · nlinarith
    · -- R1 < r ≤ R2
      have hr1 : R1 < r := not_le.mp hb
      have hr0 : 0 < r := by linarith
      have key : 2 * π * (R2 ^ 2 - r ^ 2 / 3) - 4 * π * R1 ^ 3 / (3 * r) - 2 * π * (R2 ^ 2 - R1 ^ 2) =
          -(2 * π * ((r - R1) ^ 2 * (r + 2 * R1)) / (3 * r)) := by field_simp; ring
      have : 0 ≤ 2 * π * ((r - R1) ^ 2 * (r + 2 * R1)) / (3 * r) := by positivity
      linarith
    · exact absurd (hb.trans h12) ha
    · have hr2 : R2 < r := not_le.mp ha
      have hr0 : 0 < r := by linarith
      have key : 4 * π * R2 ^ 3 / (3 * r) - 4 * π * R1 ^ 3 / (3 * r) ≤
          4 * π * (R2 ^ 3 - R1 ^ 3) / (3 * R2) := by
        rw [← sub_div, ← mul_sub]
        have : R1 ^ 3 ≤ R2 ^ 3 := pow_le_pow_left₀ h1.le h12 3
        exact div_le_div_of_nonneg_left (by nlinarith) (by linarith) (by linarith)
      have key2 : 4 * π * (R2 ^ 3 - R1 ^ 3) / (3 * R2) ≤ 2 * π * (R2 ^ 2 - R1 ^ 2) := by
        rw [div_le_iff₀ (by linarith)]
        nlinarith [mul_nonneg (mul_nonneg hπ.le (sq_nonneg (R2 - R1))) (by linarith : 0 ≤ R2 + 2 * R1)]
      linarith
  have shell_pot : ∀ (R1 R2 : ℝ) (h1 : 0 < R1) (h12 : R1 ≤ R2) (x : K3), IntegrableOn (fun y => 1 / ‖x - y‖) (Metric.ball (0 : K3) R2 \ Metric.ball 0 R1) ∧ ∫ y in Metric.ball (0 : K3) R2 \ Metric.ball 0 R1, 1 / ‖x - y‖ ≤ 2 * π * (R2 ^ 2 - R1 ^ 2) := by
    intro R1 R2 h1 h12 x
    obtain ⟨i2, e2⟩ := newton_ball R2 (by linarith) x
    obtain ⟨i1, e1⟩ := newton_ball R1 h1 x
    refine ⟨i2.mono_set diff_subset, ?_⟩
    rw [setIntegral_sdiff Metric.isOpen_ball.measurableSet i2 (Metric.ball_subset_ball h12), e2, e1]
    exact ballPotential_sub_le R1 R2 ‖x‖ h1 h12 (norm_nonneg _)
  have measurableSet_unitCube' : ∀ (c : Fin 3 → ℝ), MeasurableSet (unitCube c) := by
    intro c
    exact (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm.measurable (MeasurableSet.univ_pi fun _ => measurableSet_Ico)
  have crossW_nonneg : ∀ (d : Site), (0 : ℝ) ≤ (crossW d : ℝ) / 12 := by
    intro d
    have : (0 : ℤ) ≤ crossW d := by unfold crossW; split_ifs <;> norm_num
    positivity
  have kR_nonneg : ∀ (x : K3), 0 ≤ kR x := by
    intro x
    exact Finset.sum_nonneg fun d _ => mul_nonneg (crossW_nonneg d) (Set.indicator_nonneg (fun _ _ => zero_le_one) _)
  have measurable_kR : Measurable kR := by
    exact Finset.measurable_sum _ fun _ _ => measurable_const.mul
        ((measurable_const.indicator (measurableSet_unitCube' _)))
  have crossMeasure_eq : crossMeasure = volume.withDensity (fun x => ENNReal.ofReal (kR x)) := by
    ext s hs
    rw [withDensity_apply _ hs, crossMeasure, Measure.finset_sum_apply]
    have e : ∀ x, ENNReal.ofReal (kR x) =
        ∑ d ∈ crossSupport, ENNReal.ofReal ((crossW d : ℝ) / 12) *
          (unitCube (crossCentre d)).indicator 1 x := by
      intro x
      rw [kR, ENNReal.ofReal_sum_of_nonneg (s := crossSupport)
        (f := fun d => (crossW d : ℝ) / 12 * (unitCube (crossCentre d)).indicator 1 x)
        fun d _ => mul_nonneg (crossW_nonneg d) (Set.indicator_nonneg (fun _ _ => zero_le_one) _)]
      refine Finset.sum_congr rfl fun d _ => ?_
      rw [ENNReal.ofReal_mul (crossW_nonneg d)]
      by_cases hx : x ∈ unitCube (crossCentre d) <;> simp [hx]
    simp_rw [e]
    rw [lintegral_finset_sum (s := crossSupport)
      (f := fun d a => ENNReal.ofReal ((crossW d : ℝ) / 12) * (unitCube (crossCentre d)).indicator 1 a)
      fun d _ => measurable_const.mul (measurable_const.indicator (measurableSet_unitCube' _))]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, Measure.smul_apply, smul_eq_mul, Measure.restrict_apply hs]
    congr 1
    rw [← lintegral_indicator_one (hs.inter (measurableSet_unitCube' _)), ← lintegral_indicator hs]
    congr 1; ext x
    by_cases h1 : x ∈ s <;> by_cases h2 : x ∈ unitCube (crossCentre d) <;> simp [h1, h2]
  have integral_cross_prod : ∀ (G : K3 × K3 → ℝ), ∫ p, G p ∂(crossMeasure.prod crossMeasure) = ∫ p, kR p.1 * kR p.2 * G p ∂(volume.prod volume) := by
    intro G
    have hm : Measurable fun z : K3 × K3 => ENNReal.ofReal (kR z.1) * ENNReal.ofReal (kR z.2) :=
      (measurable_kR.comp measurable_fst).ennreal_ofReal.mul
        (measurable_kR.comp measurable_snd).ennreal_ofReal
    have hP : crossMeasure.prod crossMeasure =
        (volume.prod volume : Measure (K3 × K3)).withDensity
          (fun z : K3 × K3 => ENNReal.ofReal (kR z.1) * ENNReal.ofReal (kR z.2)) := by
      rw [crossMeasure_eq]
      exact prod_withDensity measurable_kR.ennreal_ofReal measurable_kR.ennreal_ofReal
    rw [hP, integral_withDensity_eq_integral_toReal_smul hm
      (Filter.Eventually.of_forall fun _ => ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top)]
    congr 1; ext p
    rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (kR_nonneg _), ENNReal.toReal_ofReal (kR_nonneg _),
      smul_eq_mul]
  have mem_unitCube_iff : ∀ (x : K3) (d : Site), x ∈ unitCube (crossCentre d) ↔ flr x = d := by
    intro x d
    have e : x ∈ unitCube (crossCentre d) ↔ ∀ i : Fin 3,
        (coord d i : ℝ) - 1 / 2 ≤ x i ∧ x i < (coord d i : ℝ) + 1 / 2 := by
      simp only [unitCube, Set.mem_preimage, Set.mem_univ_pi, Set.mem_Ico, crossCentre]; rfl
    rw [e, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ, flr, Prod.ext_iff, Prod.ext_iff,
      Int.floor_eq_iff, Int.floor_eq_iff, Int.floor_eq_iff]
    simp only [Fin.succ_zero_eq_one, Fin.succ_one_eq_two, coord_zero, coord_one, coord_two, IsEmpty.forall_iff,
      and_true]
    constructor
    · rintro ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩
      exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    · rintro ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩
      exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  have crossW_eq_zero : ∀ (d : Site) (hd : d ∉ crossSupport), crossW d = 0 := by
    intro d hd
    unfold crossW
    have : d ≠ (0, 0, 0) := fun h => hd (h ▸ by decide)
    simp [this, hd]
  have kR_eq : ∀ (x : K3), kR x = (crossW (flr x) : ℝ) / 12 := by
    intro x
    rw [kR]
    have : ∀ d, (crossW d : ℝ) / 12 * (CrossMeasure.unitCube (CrossMeasure.crossCentre d)).indicator 1 x =
        if flr x = d then (crossW d : ℝ) / 12 else 0 := by
      intro d
      by_cases h : flr x = d
      · rw [Set.indicator_of_mem ((mem_unitCube_iff x d).mpr h), if_pos h]; simp
      · rw [Set.indicator_of_notMem (fun hm => h ((mem_unitCube_iff x d).mp hm)), if_neg h]; simp
    simp_rw [this]
    rw [Finset.sum_ite_eq]
    split_ifs with h
    · rfl
    · rw [crossW_eq_zero _ h]; simp
  have ι_apply : ∀ (a : Site) (i : Fin 3), ι a i = (coord a i : ℝ) := by
    intro a i
    exact rfl
  have flr_sub : ∀ (x : K3) (a : Site), flr (x - ι a) = flr x - a := by
    intro x a
    have h : ∀ i, (x - ι a) i = x i - (coord a i : ℝ) := fun i => rfl
    simp only [flr, h, coord_zero, coord_one, coord_two]
    rw [Prod.ext_iff, Prod.ext_iff]
    simp only [Prod.fst_sub, Prod.snd_sub]
    refine ⟨?_, ?_, ?_⟩ <;>
    · rw [show ∀ (t : ℝ) (n : ℤ), t - n + 1 / 2 = (t + 1 / 2) - n from fun t n => by ring, Int.floor_sub_intCast]
  have kR_sub : ∀ (x : K3) (a : Site), kR (x - ι a) = (crossW (flr x - a) : ℝ) / 12 := by
    intro x a
    rw [kR_eq, flr_sub]
  have norm_sq_K3 : ∀ (y : K3), ‖y‖ ^ 2 = y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 := by
    intro y
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _), Fin.sum_univ_three]
    simp [Real.norm_eq_abs, sq_abs]
  have norm_ι_sq : ∀ (a : Site), ‖ι a‖ ^ 2 = (normSq a : ℝ) := by
    intro a
    rw [norm_sq_K3]; simp [ι_apply, coord, normSq]
  have ι_sub : ∀ (a b : Site), ι a - ι b = ι (a - b) := by
    intro a b
    ext i; simp only [PiLp.sub_apply, ι_apply]
    fin_cases i <;> simp [coord]
  have norm_lt_two : ∀ (y : K3) (hy : flr y ∈ crossSupport), ‖y‖ < 2 := by
    intro y hy
    have hb : ∀ i : Fin 3, ∀ n : ℤ, ⌊y i + 1 / 2⌋ = n → |y i| ≤ |(n : ℝ)| + 1 / 2 := by
      intro i n hn
      have h1 := Int.floor_le (y i + 1 / 2); have h2 := Int.lt_floor_add_one (y i + 1 / 2)
      rw [hn] at h1 h2
      rw [abs_le]; constructor <;> cases abs_cases (n : ℝ) <;> linarith
    obtain ⟨b0, b1, b2⟩ := And.intro (hb 0 _ rfl) (And.intro (hb 1 _ rfl) (hb 2 _ rfl))
    have hsq : ‖y‖ ^ 2 ≤ (|(⌊y 0 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 + (|(⌊y 1 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 +
        (|(⌊y 2 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 := by
      rw [norm_sq_K3]
      have := sq_le_sq' (neg_le_of_abs_le b0 |>.trans' (by linarith [abs_nonneg (y 0)])) (le_of_abs_le b0)
      nlinarith [sq_abs (y 0), sq_abs (y 1), sq_abs (y 2), abs_nonneg (y 0), abs_nonneg (y 1),
        abs_nonneg (y 2), mul_le_mul b0 b0 (abs_nonneg _) (by positivity),
        mul_le_mul b1 b1 (abs_nonneg _) (by positivity), mul_le_mul b2 b2 (abs_nonneg _) (by positivity)]
    have hs : (|(⌊y 0 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 + (|(⌊y 1 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 +
        (|(⌊y 2 + 1 / 2⌋ : ℝ)| + 1 / 2) ^ 2 ≤ 11 / 4 := by
      have key : ∀ d ∈ crossSupport, (2 * |d.1| + 1) ^ 2 + (2 * |d.2.1| + 1) ^ 2 + (2 * |d.2.2| + 1) ^ 2 ≤ 11 := by
        decide
      have := key _ hy
      simp only [flr] at this
      have hc : ((2 * |⌊y 0 + 1 / 2⌋| + 1) ^ 2 + (2 * |⌊y 1 + 1 / 2⌋| + 1) ^ 2 +
          (2 * |⌊y 2 + 1 / 2⌋| + 1) ^ 2 : ℤ) ≤ 11 := this
      have hc' : ((2 * |(⌊y 0 + 1 / 2⌋ : ℝ)| + 1) ^ 2 + (2 * |(⌊y 1 + 1 / 2⌋ : ℝ)| + 1) ^ 2 +
          (2 * |(⌊y 2 + 1 / 2⌋ : ℝ)| + 1) ^ 2 : ℝ) ≤ 11 := by exact_mod_cast hc
      nlinarith
    nlinarith [norm_nonneg y]
  have fP_eq : ∀ (P : Finset Site) (x : K3), fP P x = (∑ d ∈ crossSupport, if flr x - d ∈ P then (crossW d : ℝ) else 0) / 12 := by
    intro P x
    rw [fP, Finset.sum_div]
    simp_rw [kR_sub]
    have hR : ∀ d ∈ crossSupport, (if flr x - d ∈ P then (crossW d : ℝ) else 0) / 12 =
        ∑ a ∈ P, if a = flr x - d then (crossW (flr x - a) : ℝ) / 12 else 0 := by
      intro d _
      rw [Finset.sum_ite_eq']
      split_ifs <;> simp_all
    rw [Finset.sum_congr rfl hR, Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    have : ∀ d, (a = flr x - d) ↔ (d = flr x - a) := fun d => by constructor <;> intro h <;> subst h <;> abel
    simp_rw [this]
    rw [Finset.sum_ite_eq']
    split_ifs with h
    · rfl
    · rw [crossW_eq_zero _ h]; simp
  have fP_le : ∀ (P : Finset Site) (hP : ∀ a ∈ P, IsFcc a) (x : K3), fP P x ≤ 1 / 2 := by
    intro P hP x
    rw [fP_eq, div_le_iff₀ (by norm_num : (0:ℝ) < 12)]
    have hu := cross_uniform (flr x)
    have hu' : (∑ d ∈ crossSupport, if IsFcc (flr x - d) then (crossW d : ℝ) else 0) = 6 := by
      exact_mod_cast hu
    calc _ ≤ ∑ d ∈ crossSupport, if IsFcc (flr x - d) then (crossW d : ℝ) else 0 := by
          refine Finset.sum_le_sum fun d _ => ?_
          have hw : (0 : ℝ) ≤ crossW d := by have := crossW_nonneg d; linarith
          split_ifs with h1 h2 <;> first | exact le_rfl | exact hw | exact le_rfl | exact absurd (hP _ h1) h2
      _ = 1 / 2 * 12 := by rw [hu']; norm_num
  have fP_full : ∀ (P : Finset Site) (x : K3) (hfull : ∀ d ∈ crossSupport, IsFcc (flr x - d) → flr x - d ∈ P) (hP : ∀ a ∈ P, IsFcc a), fP P x = 1 / 2 := by
    intro P x hfull hP
    rw [fP_eq]
    have hu := cross_uniform (flr x)
    have hu' : (∑ d ∈ crossSupport, if IsFcc (flr x - d) then (crossW d : ℝ) else 0) = 6 := by
      exact_mod_cast hu
    have : (∑ d ∈ crossSupport, if flr x - d ∈ P then (crossW d : ℝ) else 0) =
        ∑ d ∈ crossSupport, if IsFcc (flr x - d) then (crossW d : ℝ) else 0 :=
      Finset.sum_congr rfl fun d hd => by
        by_cases h : IsFcc (flr x - d)
        · rw [if_pos (hfull d hd h), if_pos h]
        · rw [if_neg (fun hm => h (hP _ hm)), if_neg h]
    rw [this, hu']; norm_num
  have fP_zero : ∀ (P : Finset Site) (x : K3) (h : ∀ a ∈ P, flr x - a ∉ crossSupport), fP P x = 0 := by
    intro P x h
    exact Finset.sum_eq_zero fun a ha => by rw [kR_sub, crossW_eq_zero _ (h a ha)]; simp
  have fP_nonneg : ∀ (P : Finset Site) (x : K3), 0 ≤ fP P x := by
    intro P x
    exact Finset.sum_nonneg fun _ _ => kR_nonneg _
  have kR_le_ball : ∀ (x : K3), |kR x| ≤ 1 / 2 * (Metric.ball (0 : K3) 2).indicator 1 x := by
    intro x
    rw [abs_of_nonneg (kR_nonneg x)]
    by_cases h : flr x ∈ crossSupport
    · have hx : x ∈ Metric.ball (0 : K3) 2 := by rw [mem_ball_zero_iff]; exact norm_lt_two x h
      rw [Set.indicator_of_mem hx, kR_eq]
      have : crossW (flr x) ≤ 6 := by unfold crossW; split_ifs <;> norm_num
      have : (crossW (flr x) : ℝ) ≤ 6 := by exact_mod_cast this
      simp; linarith
    · rw [kR_eq, crossW_eq_zero _ h]; simp [Set.indicator_nonneg]
  have kR_integral : Integrable kR ∧ ∫ x, kR x = 1 := by
    have hl : ∫⁻ x, ENNReal.ofReal (kR x) = 1 := by
      rw [← setLIntegral_univ, ← withDensity_apply _ MeasurableSet.univ, ← crossMeasure_eq, measure_univ]
    have hi : Integrable kR := by
      refine ⟨measurable_kR.aestronglyMeasurable, ?_⟩
      rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall kR_nonneg), hl]
      exact ENNReal.one_lt_top
    refine ⟨hi, ?_⟩
    rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall kR_nonneg)
      measurable_kR.aestronglyMeasurable, hl, ENNReal.toReal_one]
  have fP_integral : ∀ (P : Finset Site), Integrable (fP P) ∧ ∫ x, fP P x = P.card := by
    intro P
    have hi : ∀ a, Integrable fun x => kR (x - ι a) := fun a => Integrable.comp_sub_right kR_integral.1 _
    have : fP P = fun x => ∑ a ∈ P, kR (x - ι a) := rfl
    rw [this]
    refine ⟨integrable_finset_sum _ fun a _ => hi a, ?_⟩
    rw [integral_finset_sum _ fun a _ => hi a]
    simp [integral_sub_right_eq_self, kR_integral.2]
  have measurable_fP : ∀ (P : Finset Site), Measurable (fP P) := by
    intro P
    exact Finset.measurable_sum _ fun _ _ => measurable_kR.comp (measurable_id.sub_const _)
  have shift_mp : ∀ (u v : K3), MeasurePreserving ((MeasurableEquiv.addRight u).prodCongr (MeasurableEquiv.addRight v)) (volume.prod volume : Measure (K3 × K3)) (volume.prod volume) := by
    intro u v
    exact (measurePreserving_add_right volume u).prod (measurePreserving_add_right volume v)
  have integral_shift : ∀ (F : K3 × K3 → ℝ) (u v : K3), ∫ p, F (p.1 + u, p.2 + v) ∂(volume.prod volume) = ∫ p, F p ∂(volume.prod volume) := by
    intro F u v
    exact (shift_mp u v).integral_comp' F
  have integrable_shift : ∀ (F : K3 × K3 → ℝ) (u v : K3), Integrable (fun p => F (p.1 + u, p.2 + v)) (volume.prod volume) ↔ Integrable F (volume.prod volume) := by
    intro F u v
    exact (shift_mp u v).integrable_comp_emb (MeasurableEquiv.measurableEmbedding _)
  have Epair_basic : ∀ (z : K3), Integrable (fun p : K3 × K3 => kR (p.1 - z) * kR p.2 / ‖p.1 - p.2‖) (volume.prod volume) ∧ |Epair z| ≤ 4 * π := by
    intro z
    have hb := fun x => ball_pot 2 two_pos x
    obtain ⟨h1, h2⟩ := coulomb_pairing (fun x => kR (x - z)) kR
      (Integrable.comp_sub_right kR_integral.1 z) measurable_kR (Metric.ball 0 2)
      Metric.isOpen_ball.measurableSet (1 / 2) (2 * π * 2 ^ 2) (by norm_num) kR_le_ball
      (fun x => (hb x).1) (fun x => (hb x).2)
    refine ⟨h1, ?_⟩
    have hint : ∫ x, |kR (x - z)| = 1 := by
      simp_rw [abs_of_nonneg (kR_nonneg _)]
      rw [integral_sub_right_eq_self (fun x => kR x) z, kR_integral.2]
    unfold Epair E
    rw [hint] at h2
    linarith
  have Epair_far : ∀ (z : K3) (hz : 32 ≤ ‖z‖), |Epair z - 1 / ‖z‖| ≤ 276 * (2 * 2) ^ 4 / ‖z‖ ^ 5 := by
    intro z hz
    have hf := (CrossMeasure.crossMeasure_facts).2.2 z hz
    rw [integral_cross_prod] at hf
    convert hf using 3
    unfold Epair E
    rw [← integral_shift _ z 0]
    congr 1; ext p
    simp only [add_sub_cancel_right, add_zero]
    rw [mul_one_div]
    congr 2
    abel
  have card_box : ∀ (k : ℕ), (box k).card = (2 * k + 1) ^ 3 := by
    intro k
    simp only [box, Finset.card_product, Int.card_Icc]
    have : (k : ℤ) + 1 - -(k : ℤ) = ((2 * k + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [this, Int.toNat_natCast]; ring
  have mem_box_iff : ∀ (k : ℕ) (z : Site), z ∈ box k ↔ supNorm z ≤ k := by
    intro k z
    obtain ⟨a, b, c⟩ := z
    simp only [box, Finset.mem_product, Finset.mem_Icc, supNorm, max_le_iff]
    omega
  have card_shell : ∀ (k : ℕ) (hk : 1 ≤ k), ((box k).filter (fun z => supNorm z = k)).card = 24 * k ^ 2 + 2 := by
    intro k hk
    have hsplit : (box k).filter (fun z => supNorm z = k) = box k \ box (k - 1) := by
      ext z; simp only [Finset.mem_filter, Finset.mem_sdiff, mem_box_iff]; omega
    have hsub : box (k - 1) ⊆ box k := by
      intro z; simp only [mem_box_iff]; omega
    rw [hsplit, Finset.card_sdiff, Finset.inter_eq_left.mpr hsub, card_box, card_box]
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    have : (2 * (j + 1) + 1) ^ 3 = (2 * j + 1) ^ 3 + (24 * (j + 1) ^ 2 + 2) := by ring
    omega
  have sum_inv_sq_le : ∀ (n : ℕ), ∑ k ∈ Finset.Icc 1 n, (1 : ℝ) / (k : ℝ) ^ 2 ≤ 2 - 1 / (max n 1 : ℕ) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_Icc_succ_top (by omega)]
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · norm_num
      · have hmax : (max n 1 : ℕ) = n := by omega
        have hmax' : (max (n + 1) 1 : ℕ) = n + 1 := by omega
        rw [hmax] at ih; rw [hmax']
        have hn' : (0 : ℝ) < n := by exact_mod_cast hn
        have key : 1 / ((n + 1 : ℕ) : ℝ) ^ 2 ≤ 1 / (n : ℝ) - 1 / ((n + 1 : ℕ) : ℝ) := by
          push_cast
          rw [div_sub_div _ _ hn'.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith
        linarith
  have lattice_sum_le : ∀ (S : Finset Site), ∑ z ∈ S.filter (· ≠ 0), (1 : ℝ) / (supNorm z : ℝ) ^ 4 ≤ 52 := by
    intro S
    set M := S.sup supNorm
    have hsub : S.filter (· ≠ 0) ⊆ (box M).filter (· ≠ 0) := by
      intro z hz
      simp only [Finset.mem_filter] at hz ⊢
      exact ⟨(mem_box_iff M z).mpr (Finset.le_sup hz.1), hz.2⟩
    have hnn : ∀ z ∈ (box M).filter (· ≠ 0), z ∉ S.filter (· ≠ 0) →
        (0 : ℝ) ≤ 1 / (supNorm z : ℝ) ^ 4 := fun _ _ _ => by positivity
    refine (Finset.sum_le_sum_of_subset_of_nonneg hsub hnn).trans ?_
    have hmaps : ∀ z ∈ (box M).filter (· ≠ 0), supNorm z ∈ Finset.Icc 1 M := by
      intro z hz
      simp only [Finset.mem_filter, mem_box_iff] at hz
      simp only [Finset.mem_Icc]
      refine ⟨?_, hz.1⟩
      obtain ⟨a, b, c⟩ := z
      by_contra h
      apply hz.2
      simp only [supNorm] at h
      show (a, b, c) = ((0 : ℤ), (0 : ℤ), (0 : ℤ))
      simp only [Prod.mk.injEq]; omega
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    have hfib : ∀ k ∈ Finset.Icc 1 M,
        ∑ z ∈ ((box M).filter (· ≠ 0)).filter (fun z => supNorm z = k), (1 : ℝ) / (supNorm z : ℝ) ^ 4
          ≤ 26 * (1 / (k : ℝ) ^ 2) := by
      intro k hk
      simp only [Finset.mem_Icc] at hk
      have hfeq : ((box M).filter (· ≠ 0)).filter (fun z => supNorm z = k) =
          (box k).filter (fun z => supNorm z = k) := by
        ext z; simp only [Finset.mem_filter, mem_box_iff]
        constructor
        · rintro ⟨⟨_, _⟩, h⟩; exact ⟨h.le, h⟩
        · rintro ⟨_, h⟩
          refine ⟨⟨by omega, ?_⟩, h⟩
          rintro rfl; simp [supNorm] at h; omega
      rw [hfeq, Finset.sum_congr rfl (fun z hz => by rw [(Finset.mem_filter.mp hz).2]),
        Finset.sum_const, card_shell k hk.1, nsmul_eq_mul]
      have hk0 : (0 : ℝ) < k := by exact_mod_cast hk.1
      push_cast
      rw [show (1 : ℝ) / (k : ℝ) ^ 4 = 1 / (k : ℝ) ^ 2 * (1 / (k : ℝ) ^ 2) by field_simp]
      have h1 : (1 : ℝ) / (k : ℝ) ^ 2 ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.one_le_pow _ _ hk.1
      have h0 : (0 : ℝ) ≤ 1 / (k : ℝ) ^ 2 := by positivity
      have : (24 * (k : ℝ) ^ 2 + 2) * (1 / (k : ℝ) ^ 2) = 24 + 2 * (1 / (k : ℝ) ^ 2) := by
        field_simp
      nlinarith
    refine (Finset.sum_le_sum hfib).trans ?_
    rw [← Finset.mul_sum]
    have := sum_inv_sq_le M
    have hpos : (0 : ℝ) ≤ 1 / (max M 1 : ℕ) := by positivity
    nlinarith
  have supNorm_sq_le : ∀ (w : Site), ((supNorm w : ℕ) : ℝ) ^ 2 ≤ (normSq w : ℝ) := by
    intro w
    have e : (normSq w : ℝ) = (w.1.natAbs : ℝ) ^ 2 + (w.2.1.natAbs : ℝ) ^ 2 + (w.2.2.natAbs : ℝ) ^ 2 := by
      simp only [normSq]; push_cast
      rw [Nat.cast_natAbs, Nat.cast_natAbs, Nat.cast_natAbs]
      simp [sq_abs]
    rw [e, supNorm]
    rcases max_choice w.2.1.natAbs w.2.2.natAbs with h | h <;>
    rcases max_choice w.1.natAbs (max w.2.1.natAbs w.2.2.natAbs) with h' | h' <;>
    · rw [h']; try rw [h]
      all_goals nlinarith [sq_nonneg (w.1.natAbs : ℝ), sq_nonneg (w.2.1.natAbs : ℝ), sq_nonneg (w.2.2.natAbs : ℝ)]
  have one_le_supNorm : ∀ (w : Site) (hw : w ≠ 0), 1 ≤ supNorm w := by
    intro w hw
    by_contra h
    apply hw
    have h0 : supNorm w = 0 := by omega
    simp only [supNorm, Nat.max_eq_zero_iff, Int.natAbs_eq_zero] at h0
    obtain ⟨h1, h2, h3⟩ := h0
    ext <;> simp [h1, h2, h3]
  have supNorm_le_norm : ∀ (w : Site), (supNorm w : ℝ) ≤ ‖ι w‖ := by
    intro w
    have := supNorm_sq_le w
    rw [← norm_ι_sq] at this
    exact pow_le_pow_iff_left₀ (Nat.cast_nonneg _) (norm_nonneg _) two_ne_zero |>.mp this
  have Epair_uniform : ∀ (w : Site) (hw : w ≠ 0), |Epair (ι w) - 1 / ‖ι w‖| ≤ 17 * 32 ^ 4 / (supNorm w : ℝ) ^ 4 := by
    intro w hw
    have hs1 : (1 : ℝ) ≤ supNorm w := by exact_mod_cast one_le_supNorm w hw
    have hsn := supNorm_le_norm w
    have hn1 : 1 ≤ ‖ι w‖ := hs1.trans hsn
    have hs4 : (0 : ℝ) < (supNorm w : ℝ) ^ 4 := by positivity
    by_cases hfar : 32 ≤ ‖ι w‖
    · have h := Epair_far _ hfar
      refine h.trans ?_
      rw [div_le_div_iff₀ (by positivity) hs4]
      have h5 : (supNorm w : ℝ) ^ 4 * 32 ≤ ‖ι w‖ ^ 5 := by
        have := pow_le_pow_left₀ (by linarith) hsn 4
        calc (supNorm w : ℝ) ^ 4 * 32 ≤ ‖ι w‖ ^ 4 * ‖ι w‖ := mul_le_mul this hfar (by norm_num) (by positivity)
          _ = ‖ι w‖ ^ 5 := by ring
      nlinarith
    · push_neg at hfar
      have h1 := (Epair_basic (ι w)).2
      have hinv : 1 / ‖ι w‖ ≤ 1 := by rw [div_le_one (by linarith)]; exact hn1
      have hinv0 : 0 ≤ 1 / ‖ι w‖ := by positivity
      have hpi := Real.pi_le_four
      have hle : |Epair (ι w) - 1 / ‖ι w‖| ≤ 17 := by
        calc _ ≤ |Epair (ι w)| + |1 / ‖ι w‖| := abs_sub _ _
          _ ≤ 4 * π + 1 := by rw [abs_of_nonneg hinv0]; linarith
          _ ≤ 17 := by linarith
      refine hle.trans ?_
      rw [le_div_iff₀ hs4]
      have : (supNorm w : ℝ) ^ 4 ≤ 32 ^ 4 := pow_le_pow_left₀ (by linarith) (by linarith) 4
      nlinarith
  have pair_error_sum : ∀ (P : Finset Site), |∑ q ∈ P.offDiag, (Epair (ι (q.1 - q.2)) - 1 / ‖ι (q.1 - q.2)‖)| ≤ 52 * (17 * 32 ^ 4) * P.card := by
    intro P
    set C : ℝ := 17 * 32 ^ 4
    let G : Site × Site → ℝ := fun q => if q.1 = q.2 then 0 else C / (supNorm (q.1 - q.2) : ℝ) ^ 4
    have hG0 : ∀ q, 0 ≤ G q := fun q => by simp only [G]; split_ifs <;> positivity
    calc _ ≤ ∑ q ∈ P.offDiag, |Epair (ι (q.1 - q.2)) - 1 / ‖ι (q.1 - q.2)‖| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ q ∈ P.offDiag, G q := Finset.sum_le_sum fun q hq => by
          obtain ⟨-, -, hne⟩ := Finset.mem_offDiag.mp hq
          simp only [G, if_neg hne]
          exact Epair_uniform _ (sub_ne_zero.mpr hne)
      _ ≤ ∑ q ∈ P ×ˢ P, G q := Finset.sum_le_sum_of_subset_of_nonneg
          (fun q hq => by obtain ⟨h1, h2, -⟩ := Finset.mem_offDiag.mp hq; exact Finset.mem_product.mpr ⟨h1, h2⟩)
          (fun q _ _ => hG0 q)
      _ = ∑ a ∈ P, ∑ b ∈ P, G (a, b) := Finset.sum_product _ _ _
      _ ≤ ∑ a ∈ P, 52 * C := Finset.sum_le_sum fun a _ => by
          have hinj : Set.InjOn (fun b => a - b) P := fun b _ c _ h => by simpa using h
          have e : ∑ b ∈ P, G (a, b) = C * ∑ z ∈ (P.image (fun b => a - b)).filter (· ≠ 0),
              (1 : ℝ) / (supNorm z : ℝ) ^ 4 := by
            rw [Finset.sum_filter, Finset.sum_image hinj, Finset.mul_sum]
            refine Finset.sum_congr rfl fun b _ => ?_
            simp only [G, sub_ne_zero]
            by_cases h : a = b <;> simp [h, div_eq_mul_inv]
          rw [e]
          have := lattice_sum_le (P.image (fun b => a - b))
          have hC : 0 ≤ C := by positivity
          nlinarith
      _ = 52 * C * P.card := by rw [Finset.sum_const, nsmul_eq_mul]; ring
  have pair_term : ∀ (a b : Site), Integrable (fun p : K3 × K3 => kR (p.1 - ι a) * kR (p.2 - ι b) / ‖p.1 - p.2‖) (volume.prod volume) ∧ ∫ p : K3 × K3, kR (p.1 - ι a) * kR (p.2 - ι b) / ‖p.1 - p.2‖ ∂(volume.prod volume) = Epair (ι (a - b)) := by
    intro a b
    have e : (fun p : K3 × K3 => (fun q : K3 × K3 => kR (q.1 - ι a) * kR (q.2 - ι b) / ‖q.1 - q.2‖)
        (p.1 + ι b, p.2 + ι b)) = fun p => kR (p.1 - ι (a - b)) * kR p.2 / ‖p.1 - p.2‖ := by
      funext p
      simp only [add_sub_cancel_right, add_sub_add_right_eq_sub, ← ι_sub]
      congr 3; abel
    constructor
    · rw [← integrable_shift _ (ι b) (ι b), e]; exact (Epair_basic _).1
    · rw [← integral_shift _ (ι b) (ι b), e]; rfl
  have E_fP : ∀ (P : Finset Site), Integrable (fun p : K3 × K3 => fP P p.1 * fP P p.2 / ‖p.1 - p.2‖) (volume.prod volume) ∧ E (fP P) (fP P) = ∑ a ∈ P, ∑ b ∈ P, Epair (ι (a - b)) := by
    intro P
    have e : (fun p : K3 × K3 => fP P p.1 * fP P p.2 / ‖p.1 - p.2‖) =
        fun p => ∑ a ∈ P, ∑ b ∈ P, kR (p.1 - ι a) * kR (p.2 - ι b) / ‖p.1 - p.2‖ := by
      funext p
      simp only [fP, Finset.sum_mul, Finset.mul_sum, Finset.sum_div]
      exact Finset.sum_comm
    have hi : ∀ a b, Integrable (fun p : K3 × K3 => kR (p.1 - ι a) * kR (p.2 - ι b) / ‖p.1 - p.2‖)
        (volume.prod volume) := fun a b => (pair_term a b).1
    constructor
    · rw [e]; exact integrable_finset_sum _ fun a _ => integrable_finset_sum _ fun b _ => hi a b
    · unfold E
      rw [e, integral_finset_sum _ fun a _ => integrable_finset_sum _ fun b _ => hi a b]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [integral_finset_sum _ fun b _ => hi a b]
      exact Finset.sum_congr rfl fun b _ => (pair_term a b).2
  have pairSum_eq : ∀ (P : Finset Site), pairSum (fun m : ℤ => 1 / √(m : ℝ)) P = ∑ q ∈ P.offDiag, 1 / ‖ι (q.1 - q.2)‖ := by
    intro P
    unfold pairSum
    refine Finset.sum_congr rfl fun q _ => ?_
    show 1 / √((normSq (q.1 - q.2) : ℤ) : ℝ) = _
    rw [← norm_ι_sq, Real.sqrt_sq (norm_nonneg _)]
  have smeared_vs_sitesum : ∀ (P : Finset Site), |E (fP P) (fP P) - pairSum (fun m : ℤ => 1 / √(m : ℝ)) P| ≤ (52 * (17 * 32 ^ 4) + 4 * π) * P.card := by
    intro P
    rw [(E_fP P).2, pairSum_eq, ← Finset.sum_product' (f := fun a b => Epair (ι (a - b))),
      ← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag _)]
    have hd : ∑ q ∈ P.diag, Epair (ι (q.1 - q.2)) = P.card * Epair (ι 0) := by
      rw [Finset.sum_congr rfl fun q hq => by rw [(Finset.mem_diag.mp hq).2, sub_self],
        Finset.sum_const, Finset.diag_card, nsmul_eq_mul]
    rw [hd]
    have h1 := pair_error_sum P
    have h2 := (Epair_basic (ι 0)).2
    rw [Finset.sum_sub_distrib] at h1
    have hc : (0 : ℝ) ≤ P.card := Nat.cast_nonneg _
    have h3 : |P.card * Epair (ι 0)| ≤ 4 * π * P.card := by
      rw [abs_mul, abs_of_nonneg hc]; nlinarith
    calc _ = |P.card * Epair (ι 0) + ((∑ q ∈ P.offDiag, Epair (ι (q.1 - q.2))) -
          ∑ q ∈ P.offDiag, 1 / ‖ι (q.1 - q.2)‖)| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (by linarith)
  have fP_in : ∀ (P : Finset Site) (N : ℤ) (hfill : ∀ x, IsFcc x → normSq x < N → x ∈ P) (hfcc : ∀ a ∈ P, IsFcc a) (x : K3) (hx : ‖x‖ + 2 ≤ √(N : ℝ)), fP P x = 1 / 2 := by
    intro P N hfill hfcc x hx
    refine fP_full P x (fun d hd hf => hfill _ hf ?_) hfcc
    set a := flr x - d
    have hy : ‖x - ι a‖ < 2 := norm_lt_two _ (by rw [flr_sub, sub_sub_cancel]; exact hd)
    have ha : ‖ι a‖ < √(N : ℝ) := by
      have := norm_sub_norm_le (ι a) (ι a - x)
      rw [sub_sub_cancel, norm_sub_rev] at this
      linarith [norm_sub_rev x (ι a), norm_le_insert' (ι a) x]
    have hN : (0 : ℝ) < √(N : ℝ) := lt_of_le_of_lt (norm_nonneg _) ha
    have h2 : ‖ι a‖ ^ 2 < (N : ℝ) := by
      have := pow_lt_pow_left₀ ha (norm_nonneg _) two_ne_zero
      rwa [Real.sq_sqrt (Real.sqrt_pos.mp hN).le] at this
    rw [norm_ι_sq] at h2
    exact_mod_cast h2
  have fP_out : ∀ (P : Finset Site) (N : ℤ) (hle : ∀ a ∈ P, normSq a ≤ N) (x : K3) (hx : √(N : ℝ) + 2 ≤ ‖x‖), fP P x = 0 := by
    intro P N hle x hx
    refine fP_zero P x fun a ha hs => ?_
    have hy : ‖x - ι a‖ < 2 := norm_lt_two _ (by rw [flr_sub]; exact hs)
    have ha' : ‖ι a‖ ≤ √(N : ℝ) := by
      rw [← Real.sqrt_sq (norm_nonneg (ι a))]
      exact Real.sqrt_le_sqrt (by rw [norm_ι_sq]; exact_mod_cast hle a ha)
    have := norm_le_insert' x (ι a)
    linarith
  have gB_integral : ∀ (r : ℝ) (hr : 0 ≤ r), Integrable (gB r) ∧ ∫ x, gB r x = 2 * π / 3 * r ^ 3 := by
    intro r hr
    have hv : (volume (Metric.ball (0 : K3) r)).toReal = r ^ 3 * (π * 4 / 3) := by
      rw [EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]
    have hfin : volume (Metric.ball (0 : K3) r) ≠ ⊤ := by
      rw [EuclideanSpace.volume_ball_fin_three]
      exact ENNReal.mul_ne_top (ENNReal.pow_ne_top ENNReal.ofReal_ne_top) ENNReal.ofReal_ne_top
    refine ⟨(integrable_indicator_iff Metric.isOpen_ball.measurableSet).mpr (integrableOn_const hfin), ?_⟩
    unfold gB
    rw [integral_indicator_const _ Metric.isOpen_ball.measurableSet, smul_eq_mul, measureReal_def, hv]
    ring
  have R_close : ∀ (P : Finset Site) (N : ℤ) (hfill : ∀ x, IsFcc x → normSq x < N → x ∈ P) (hfcc : ∀ a ∈ P, IsFcc a) (hle : ∀ a ∈ P, normSq a ≤ N) (ρ : ℝ) (hρ : 0 < ρ) (hA : 2 * π * ρ ^ 3 = 3 * P.card), |√(N : ℝ) - ρ| ≤ 2 := by
    intro P N hfill hfcc hle ρ hρ hA
    set R := √(N : ℝ)
    have hR0 : 0 ≤ R := Real.sqrt_nonneg _
    obtain ⟨hfi, hfA⟩ := fP_integral P
    have hπ := Real.pi_pos
    rw [abs_le]; constructor
    · -- ρ ≤ R + 2
      obtain ⟨hgi, hgA⟩ := gB_integral (R + 2) (by linarith)
      have hm : ∫ x, fP P x ≤ ∫ x, gB (R + 2) x := integral_mono hfi hgi fun x => by
        unfold gB
        by_cases hx : x ∈ Metric.ball (0 : K3) (R + 2)
        · rw [Set.indicator_of_mem hx]; exact fP_le P hfcc x
        · rw [Set.indicator_of_notMem hx, fP_out P N hle x (by rw [mem_ball_zero_iff] at hx; linarith)]
      rw [hfA, hgA] at hm
      have : ρ ^ 3 ≤ (R + 2) ^ 3 := by nlinarith
      have := le_of_pow_le_pow_left₀ three_ne_zero (by linarith) this
      linarith
    · by_cases hR2 : R - 2 ≤ 0
      · linarith
      push_neg at hR2
      obtain ⟨hgi, hgA⟩ := gB_integral (R - 2) hR2.le
      have hm : ∫ x, gB (R - 2) x ≤ ∫ x, fP P x := integral_mono hgi hfi fun x => by
        unfold gB
        by_cases hx : x ∈ Metric.ball (0 : K3) (R - 2)
        · rw [Set.indicator_of_mem hx, fP_in P N hfill hfcc x (by rw [mem_ball_zero_iff] at hx; linarith)]
        · rw [Set.indicator_of_notMem hx]; exact fP_nonneg P x
      rw [hfA, hgA] at hm
      have : (R - 2) ^ 3 ≤ ρ ^ 3 := by nlinarith
      have := le_of_pow_le_pow_left₀ three_ne_zero hρ.le this
      linarith
  have ball_sq_integral : ∀ (ρ : ℝ) (hρ : 0 ≤ ρ), ∫ x in Metric.ball (0 : K3) ρ, ‖x‖ ^ 2 = 4 * π / 5 * ρ ^ 5 := by
    intro ρ hρ
    have h := integral_fun_norm_addHaar (volume : Measure K3) ((Set.Iio ρ).indicator fun t : ℝ => t ^ 2)
    have e1 : (fun x : K3 => (Set.Iio ρ).indicator (fun t : ℝ => t ^ 2) ‖x‖) =
        (Metric.ball (0 : K3) ρ).indicator fun x => ‖x‖ ^ 2 := by
      funext x
      by_cases hx : ‖x‖ < ρ
      · rw [Set.indicator_of_mem (show ‖x‖ ∈ Set.Iio ρ from hx),
          Set.indicator_of_mem (show x ∈ Metric.ball (0 : K3) ρ by rwa [mem_ball_zero_iff])]
      · rw [Set.indicator_of_notMem (show ‖x‖ ∉ Set.Iio ρ from hx),
          Set.indicator_of_notMem (show x ∉ Metric.ball (0 : K3) ρ by rwa [mem_ball_zero_iff])]
    rw [e1, integral_indicator Metric.isOpen_ball.measurableSet] at h
    rw [h, finrank_euclideanSpace_fin]
    have hv : (volume : Measure K3).real (Metric.ball 0 1) = 4 * π / 3 := by
      rw [measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal (by positivity)]
      ring
    have e2 : (fun y : ℝ => y ^ (3 - 1) • (Set.Iio ρ).indicator (fun t : ℝ => t ^ 2) y) =
        (Set.Iio ρ).indicator fun y => y ^ 4 := by
      funext y
      by_cases hy : y < ρ
      · rw [Set.indicator_of_mem (show y ∈ Set.Iio ρ from hy), Set.indicator_of_mem (show y ∈ Set.Iio ρ from hy),
          smul_eq_mul]; ring
      · rw [Set.indicator_of_notMem (show y ∉ Set.Iio ρ from hy),
          Set.indicator_of_notMem (show y ∉ Set.Iio ρ from hy), smul_zero]
    rw [hv, e2, setIntegral_indicator measurableSet_Iio, Set.Ioi_inter_Iio, ← integral_Ioc_eq_integral_Ioo,
      ← intervalIntegral.integral_of_le hρ, integral_pow]
    simp only [nsmul_eq_mul, smul_eq_mul]
    push_cast
    ring
  have measurable_gB : ∀ (r : ℝ), Measurable (gB r) := by
    intro r
    exact measurable_const.indicator Metric.isOpen_ball.measurableSet
  have gB_le : ∀ (r : ℝ) (y : K3), |gB r y| ≤ 1 / 2 * (Metric.ball (0 : K3) r).indicator 1 y := by
    intro r y
    unfold gB
    by_cases hy : y ∈ Metric.ball (0 : K3) r
    · rw [Set.indicator_of_mem hy, Set.indicator_of_mem hy]; norm_num
    · rw [Set.indicator_of_notMem hy, Set.indicator_of_notMem hy]; simp
  have pot_gB : ∀ (ρ : ℝ) (hρ : 0 < ρ) (x : K3), ∫ y, gB ρ y / ‖x - y‖ = 1 / 2 * ballPotential ρ ‖x‖ := by
    intro ρ hρ x
    have e : (fun y => gB ρ y / ‖x - y‖) = (Metric.ball (0 : K3) ρ).indicator fun y => 1 / 2 * (1 / ‖x - y‖) := by
      funext y; unfold gB
      by_cases hy : y ∈ Metric.ball (0 : K3) ρ
      · rw [Set.indicator_of_mem hy, Set.indicator_of_mem hy]; ring
      · rw [Set.indicator_of_notMem hy, Set.indicator_of_notMem hy, zero_div]
    rw [e, integral_indicator Metric.isOpen_ball.measurableSet, integral_const_mul, (newton_ball ρ hρ x).2]
  have E_gB : ∀ (ρ : ℝ) (hρ : 0 < ρ) (f : K3 → ℝ) (hf : Integrable f), Integrable (fun p : K3 × K3 => f p.1 * gB ρ p.2 / ‖p.1 - p.2‖) (volume.prod volume) ∧ E f (gB ρ) = ∫ x, f x * (1 / 2 * ballPotential ρ ‖x‖) ∧ Integrable (fun x => f x * (1 / 2 * ballPotential ρ ‖x‖)) := by
    intro ρ hρ f hf
    have hb := fun x => ball_pot ρ hρ x
    have hi := (coulomb_pairing f (gB ρ) hf (measurable_gB ρ) _ Metric.isOpen_ball.measurableSet (1 / 2)
      (2 * π * ρ ^ 2) (by norm_num) (gB_le ρ) (fun x => (hb x).1) (fun x => (hb x).2)).1
    have hin : ∀ x, ∫ y, f x * gB ρ y / ‖x - y‖ = f x * (1 / 2 * ballPotential ρ ‖x‖) := fun x => by
      simp_rw [mul_div_assoc]
      rw [integral_const_mul, pot_gB ρ hρ x]
    refine ⟨hi, ?_, ?_⟩
    · unfold E
      rw [integral_prod _ hi]
      congr 1; ext x
      exact hin x
    · have := hi.integral_prod_left
      simp_rw [hin] at this
      exact this
  have E_gg : ∀ (ρ : ℝ) (hρ : 0 < ρ), E (gB ρ) (gB ρ) = 8 * π ^ 2 / 15 * ρ ^ 5 := by
    intro ρ hρ
    rw [(E_gB ρ hρ _ (gB_integral ρ hρ.le).1).2.1]
    have e : (fun x => gB ρ x * (1 / 2 * ballPotential ρ ‖x‖)) =
        (Metric.ball (0 : K3) ρ).indicator fun x => π / 2 * ρ ^ 2 - π / 6 * ‖x‖ ^ 2 := by
      funext x; unfold gB
      by_cases hx : x ∈ Metric.ball (0 : K3) ρ
      · rw [Set.indicator_of_mem hx, Set.indicator_of_mem hx, ballPotential,
          if_pos (le_of_lt (mem_ball_zero_iff.mp hx))]; ring
      · rw [Set.indicator_of_notMem hx, Set.indicator_of_notMem hx, zero_mul]
    have hfin : volume (Metric.ball (0 : K3) ρ) ≠ ⊤ := by
      rw [EuclideanSpace.volume_ball_fin_three]
      exact ENNReal.mul_ne_top (ENNReal.pow_ne_top ENNReal.ofReal_ne_top) ENNReal.ofReal_ne_top
    have hsq : IntegrableOn (fun x : K3 => ‖x‖ ^ 2) (Metric.ball 0 ρ) :=
      ((continuous_norm.pow 2).continuousOn.integrableOn_compact (isCompact_closedBall (0 : K3) ρ)).mono_set
        Metric.ball_subset_closedBall
    have hc : IntegrableOn (fun _ : K3 => π / 2 * ρ ^ 2) (Metric.ball 0 ρ) := integrableOn_const hfin
    rw [e, integral_indicator Metric.isOpen_ball.measurableSet,
      integral_sub hc (hsq.const_mul _), integral_const_mul (π / 6), ball_sq_integral ρ hρ.le,
      setIntegral_const, smul_eq_mul, measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul,
      ENNReal.toReal_pow, ENNReal.toReal_ofReal hρ.le, ENNReal.toReal_ofReal (by positivity)]
    ring
  have bP_lip : ∀ (ρ r : ℝ) (hρ : 0 < ρ) (hr : 0 ≤ r) (h4 : |r - ρ| ≤ 4), |ballPotential ρ r - ballPotential ρ ρ| ≤ 7 * π * ρ := by
    intro ρ r hρ hr h4
    have hπ := Real.pi_pos
    rw [abs_le] at h4
    have hρρ : ballPotential ρ ρ = 4 * π / 3 * ρ ^ 2 := by rw [ballPotential, if_pos le_rfl]; ring
    rw [hρρ, ballPotential]
    split_ifs with h
    · have e : 2 * π * (ρ ^ 2 - r ^ 2 / 3) - 4 * π / 3 * ρ ^ 2 = 2 * π / 3 * ((ρ - r) * (ρ + r)) := by ring
      rw [e, abs_of_nonneg (by have : 0 ≤ ρ - r := by linarith
                               positivity)]
      have : (ρ - r) * (ρ + r) ≤ 4 * (2 * ρ) := mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
      nlinarith
    · push_neg at h
      have hr0 : 0 < r := by linarith
      have e : 4 * π * ρ ^ 3 / (3 * r) - 4 * π / 3 * ρ ^ 2 = -(4 * π / 3 * ρ ^ 2 * ((r - ρ) / r)) := by
        field_simp; ring
      rw [e, abs_neg, abs_of_nonneg (by have : 0 ≤ r - ρ := by linarith
                                        positivity)]
      have h1 : (r - ρ) / r ≤ 4 / ρ := by
        rw [div_le_div_iff₀ hr0 hρ]; nlinarith
      have h2 : 4 * π / 3 * ρ ^ 2 * ((r - ρ) / r) ≤ 4 * π / 3 * ρ ^ 2 * (4 / ρ) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
      have h3 : 4 * π / 3 * ρ ^ 2 * (4 / ρ) = 16 * π / 3 * ρ := by field_simp; ring
      nlinarith
  have E_swap : ∀ (g h : K3 → ℝ), E g h = E h g := by
    intro g h
    unfold E
    rw [← integral_prod_swap (fun p : K3 × K3 => h p.1 * g p.2 / ‖p.1 - p.2‖)]
    congr 1; ext p
    simp only [Prod.fst_swap, Prod.snd_swap]
    rw [norm_sub_rev, mul_comm]
  have E_split : ∀ (g h : K3 → ℝ) (hg : Integrable g) (hh : Integrable h) (Ig : ∀ f : K3 → ℝ, Integrable f → Integrable (fun p : K3 × K3 => f p.1 * g p.2 / ‖p.1 - p.2‖) (volume.prod volume)) (Ih : ∀ f : K3 → ℝ, Integrable f → Integrable (fun p : K3 × K3 => f p.1 * h p.2 / ‖p.1 - p.2‖) (volume.prod volume)), E (fun x => g x + h x) (fun x => g x + h x) = E g g + 2 * E h g + E h h := by
    intro g h hg hh Ig Ih
    have e : (fun p : K3 × K3 => (g p.1 + h p.1) * (g p.2 + h p.2) / ‖p.1 - p.2‖) =
        fun p => ((g p.1 * g p.2 / ‖p.1 - p.2‖ + h p.1 * g p.2 / ‖p.1 - p.2‖) +
          g p.1 * h p.2 / ‖p.1 - p.2‖) + h p.1 * h p.2 / ‖p.1 - p.2‖ := by
      funext p; ring
    have hgh := E_swap g h
    unfold E at hgh ⊢
    have i1 : Integrable (fun p : K3 × K3 => g p.1 * g p.2 / ‖p.1 - p.2‖ + h p.1 * g p.2 / ‖p.1 - p.2‖)
        (volume.prod volume) := (Ig g hg).add (Ig h hh)
    have i2 : Integrable (fun p : K3 × K3 => g p.1 * g p.2 / ‖p.1 - p.2‖ + h p.1 * g p.2 / ‖p.1 - p.2‖ +
        g p.1 * h p.2 / ‖p.1 - p.2‖) (volume.prod volume) := i1.add (Ih g hg)
    rw [e, integral_add i2 (Ih h hh), integral_add i1 (Ih g hg), integral_add (Ig g hg) (Ig h hh), hgh]
    ring
  have h_facts : ∀ (P : Finset Site) (N : ℤ) (hfill : ∀ x, IsFcc x → normSq x < N → x ∈ P) (hfcc : ∀ a ∈ P, IsFcc a) (hle : ∀ a ∈ P, normSq a ≤ N) (ρ : ℝ) (hρ : 0 < ρ) (hA : 2 * π * ρ ^ 3 = 3 * P.card) (y : K3), |fP P y - gB ρ y| ≤ 1 / 2 ∧ (‖y‖ + 4 ≤ ρ → fP P y - gB ρ y = 0) ∧ (ρ + 4 ≤ ‖y‖ → fP P y - gB ρ y = 0) := by
    intro P N hfill hfcc hle ρ hρ hA y
    have hR := abs_le.mp (R_close P N hfill hfcc hle ρ hρ hA)
    refine ⟨?_, fun hy => ?_, fun hy => ?_⟩
    · have h1 := fP_le P hfcc y; have h2 := fP_nonneg P y
      have h3 : 0 ≤ gB ρ y ∧ gB ρ y ≤ 1 / 2 := by
        unfold gB; by_cases hm : y ∈ Metric.ball (0 : K3) ρ
        · rw [Set.indicator_of_mem hm]; norm_num
        · rw [Set.indicator_of_notMem hm]; norm_num
      rw [abs_le]; constructor <;> linarith [h3.1, h3.2]
    · rw [fP_in P N hfill hfcc y (by linarith), gB, Set.indicator_of_mem
        (show y ∈ Metric.ball (0 : K3) ρ by rw [mem_ball_zero_iff]; linarith)]; ring
    · rw [fP_out P N hle y (by linarith), gB, Set.indicator_of_notMem
        (show y ∉ Metric.ball (0 : K3) ρ by rw [mem_ball_zero_iff]; linarith)]; ring
  -- **new: moments and the potential's Taylor step**
  have ball_norm_integral : ∀ (ρ : ℝ) (hρ : 0 ≤ ρ), ∫ x in Metric.ball (0 : K3) ρ, ‖x‖ = π * ρ ^ 4 := by
    intro ρ hρ
    have h := integral_fun_norm_addHaar (volume : Measure K3) ((Set.Iio ρ).indicator fun t : ℝ => t)
    have e1 : (fun x : K3 => (Set.Iio ρ).indicator (fun t : ℝ => t) ‖x‖) =
        (Metric.ball (0 : K3) ρ).indicator fun x => ‖x‖ := by
      funext x
      by_cases hx : ‖x‖ < ρ
      · rw [Set.indicator_of_mem (show ‖x‖ ∈ Set.Iio ρ from hx),
          Set.indicator_of_mem (show x ∈ Metric.ball (0 : K3) ρ by rwa [mem_ball_zero_iff])]
      · rw [Set.indicator_of_notMem (show ‖x‖ ∉ Set.Iio ρ from hx),
          Set.indicator_of_notMem (show x ∉ Metric.ball (0 : K3) ρ by rwa [mem_ball_zero_iff])]
    rw [e1, integral_indicator Metric.isOpen_ball.measurableSet] at h
    rw [h, finrank_euclideanSpace_fin]
    have hv : (volume : Measure K3).real (Metric.ball 0 1) = 4 * π / 3 := by
      rw [measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal (by positivity)]
      ring
    have e2 : (fun y : ℝ => y ^ (3 - 1) • (Set.Iio ρ).indicator (fun t : ℝ => t) y) =
        (Set.Iio ρ).indicator fun y => y ^ 3 := by
      funext y
      by_cases hy : y < ρ
      · rw [Set.indicator_of_mem (show y ∈ Set.Iio ρ from hy), Set.indicator_of_mem (show y ∈ Set.Iio ρ from hy),
          smul_eq_mul]; ring
      · rw [Set.indicator_of_notMem (show y ∉ Set.Iio ρ from hy),
          Set.indicator_of_notMem (show y ∉ Set.Iio ρ from hy), smul_zero]
    rw [hv, e2, setIntegral_indicator measurableSet_Iio, Set.Ioi_inter_Iio, ← integral_Ioc_eq_integral_Ioo,
      ← intervalIntegral.integral_of_le hρ, integral_pow]
    simp only [nsmul_eq_mul, smul_eq_mul]
    push_cast
    ring
  have cross_integral : ∀ (a : Site), Integrable (fun x => kR (x - ι a) * ‖x‖) ∧
      ∫ x, kR (x - ι a) * ‖x‖ = ∫ y, ‖ι a + y‖ ∂crossMeasure := by
    intro a
    set f : K3 → NNReal := fun x => Real.toNNReal (kR x) with hfdef
    have hfm : Measurable f := measurable_kR.real_toNNReal
    have hμ : crossMeasure = volume.withDensity (fun x => (f x : ENNReal)) := crossMeasure_eq
    have hsupp := (crossMeasure_facts).1
    have hg : Integrable (fun y : K3 => ‖ι a + y‖) crossMeasure := by
      have hc : Continuous (fun y : K3 => ‖ι a + y‖) := by fun_prop
      obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : K3) 2).exists_bound_of_continuousOn hc.continuousOn
      refine Integrable.of_bound hc.aestronglyMeasurable C ?_
      filter_upwards [hsupp] with x hx
      exact hC x (by simpa using hx)
    have hfg : ∀ x, f x • ‖ι a + x‖ = kR x * ‖ι a + x‖ := by
      intro x; rw [NNReal.smul_def, hfdef]; simp only [smul_eq_mul]
      rw [Real.coe_toNNReal _ (kR_nonneg x)]
    have hi : Integrable (fun x : K3 => kR x * ‖ι a + x‖) := by
      have := (integrable_withDensity_iff_integrable_smul hfm).1 (hμ ▸ hg)
      simpa only [hfg] using this
    have e : (fun x : K3 => kR (x - ι a) * ‖x‖) = fun x => (fun y => kR y * ‖ι a + y‖) (x - ι a) := by
      funext x; simp
    refine ⟨by rw [e]; exact hi.comp_sub_right _, ?_⟩
    rw [e, integral_sub_right_eq_self (fun y => kR y * ‖ι a + y‖) (ι a), hμ,
      integral_withDensity_eq_integral_smul hfm]
    simp only [hfg]
  have fP_moment : ∀ (P : Finset Site), Integrable (fun x => fP P x * ‖x‖) ∧
      ∫ x, fP P x * ‖x‖ = ∑ a ∈ P, ∫ y, ‖ι a + y‖ ∂crossMeasure := by
    intro P
    have e : (fun x => fP P x * ‖x‖) = fun x => ∑ a ∈ P, kR (x - ι a) * ‖x‖ := by
      funext x; simp only [fP, Finset.sum_mul]
    rw [e]
    refine ⟨integrable_finset_sum _ fun a _ => (cross_integral a).1, ?_⟩
    rw [integral_finset_sum _ fun a _ => (cross_integral a).1]
    exact Finset.sum_congr rfl fun a _ => (cross_integral a).2
  have gB_moment : ∀ (ρ : ℝ) (hρ : 0 ≤ ρ), Integrable (fun x => gB ρ x * ‖x‖) ∧
      ∫ x, gB ρ x * ‖x‖ = π * ρ ^ 4 / 2 := by
    intro ρ hρ
    have e : (fun x => gB ρ x * ‖x‖) = (Metric.ball (0 : K3) ρ).indicator fun x => 1 / 2 * ‖x‖ := by
      funext x; unfold gB
      by_cases hx : x ∈ Metric.ball (0 : K3) ρ
      · rw [Set.indicator_of_mem hx, Set.indicator_of_mem hx]
      · rw [Set.indicator_of_notMem hx, Set.indicator_of_notMem hx, zero_mul]
    have hn : IntegrableOn (fun x : K3 => ‖x‖) (Metric.ball 0 ρ) :=
      (continuous_norm.continuousOn.integrableOn_compact (isCompact_closedBall (0 : K3) ρ)).mono_set
        Metric.ball_subset_closedBall
    rw [e]
    refine ⟨(integrable_indicator_iff Metric.isOpen_ball.measurableSet).mpr (hn.const_mul _), ?_⟩
    rw [integral_indicator Metric.isOpen_ball.measurableSet, integral_const_mul, ball_norm_integral ρ hρ]
    ring
  have bP_taylor : ∀ (ρ r : ℝ) (hρ : 0 < ρ) (hr : 0 ≤ r),
      |ballPotential ρ r - ballPotential ρ ρ + 4 * π * ρ / 3 * (r - ρ)| ≤ 4 * π / 3 * (r - ρ) ^ 2 := by
    intro ρ r hρ hr
    have hπ := Real.pi_pos
    have hρρ : ballPotential ρ ρ = 4 * π / 3 * ρ ^ 2 := by rw [ballPotential, if_pos le_rfl]; ring
    rw [hρρ, ballPotential]
    split_ifs with h
    · have e : 2 * π * (ρ ^ 2 - r ^ 2 / 3) - 4 * π / 3 * ρ ^ 2 + 4 * π * ρ / 3 * (r - ρ) =
          -(2 * π / 3 * (r - ρ) ^ 2) := by ring
      rw [e, abs_neg, abs_of_nonneg (by positivity)]
      nlinarith [sq_nonneg (r - ρ)]
    · push_neg at h
      have hr0 : 0 < r := by linarith
      have e : 4 * π * ρ ^ 3 / (3 * r) - 4 * π / 3 * ρ ^ 2 + 4 * π * ρ / 3 * (r - ρ) =
          4 * π * ρ / 3 * ((r - ρ) ^ 2 / r) := by
        field_simp; ring
      rw [e, abs_of_nonneg (by positivity)]
      have h1 : ρ * ((r - ρ) ^ 2 / r) ≤ (r - ρ) ^ 2 := by
        rw [mul_div_assoc', div_le_iff₀ hr0]; nlinarith [sq_nonneg (r - ρ)]
      have : 4 * π * ρ / 3 * ((r - ρ) ^ 2 / r) = 4 * π / 3 * (ρ * ((r - ρ) ^ 2 / r)) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_left h1 (by positivity)
  -- **the decomposition for one filling**
  set δ : Site → ℝ := fun w => Epair (ι w) - 1 / ‖ι w‖ with hδdef
  have hδ : ∀ w, w ≠ 0 → |δ w| ≤ 17 * 32 ^ 4 / (supNorm w : ℝ) ^ 4 := fun w hw => Epair_uniform w hw
  set G := ∑' w : Site, (if IsFcc w ∧ w ≠ 0 then δ w else 0) with hGdef
  obtain ⟨Nb, hNb⟩ := bulk_tail δ (17 * 32 ^ 4) (by norm_num) hδ (ε / 3) (by linarith)
  obtain ⟨Ns, hNs⟩ := hprem.small (ε / 3) (by linarith)
  obtain ⟨Nm, hNm⟩ := cross_first_moment (ε / 12) (by linarith)
  obtain ⟨Nr, hNr⟩ := filling_radius (1 / 2) (by norm_num)
  set ρs : ℝ := 5 + 33300 / ε with hρs
  refine ⟨max (max Nb Ns) (max (max Nm Nr) ((ρs + 1) ^ 2)), fun P hF N hle hlt hN ρ hρ hA => ?_⟩
  have hNb' : Nb ≤ (N : ℝ) := (le_max_left _ _).trans ((le_max_left _ _).trans hN)
  have hNs' : Ns ≤ (N : ℝ) := (le_max_right _ _).trans ((le_max_left _ _).trans hN)
  have hNm' : Nm ≤ (N : ℝ) := (le_max_left _ _).trans ((le_max_left _ _).trans ((le_max_right _ _).trans hN))
  have hNr' : Nr ≤ (N : ℝ) := (le_max_right _ _).trans ((le_max_left _ _).trans ((le_max_right _ _).trans hN))
  have hNρ : (ρs + 1) ^ 2 ≤ (N : ℝ) := (le_max_right _ _).trans ((le_max_right _ _).trans hN)
  have hρs0 : 0 ≤ 33300 / ε := by positivity
  have hRρs : ρs + 1 ≤ √(N : ℝ) := Real.le_sqrt_of_sq_le hNρ
  have hd := abs_le.1 (hNr P hF N hle hlt hNr' ρ hρ hA)
  have hρbig : ρs ≤ ρ := by linarith
  have hρ5 : 5 ≤ ρ := by linarith
  have hc : (P.card : ℝ) = 2 * π / 3 * ρ ^ 3 := by linarith
  have hπ := Real.pi_pos
  have hpi4 := Real.pi_le_four
  have hpi2 := Real.two_le_pi
  -- bulk
  have hbulk := hNb P hF N hle hlt hNb'
  -- surface
  have hsurf := hNs P hF N hle hlt hNs' ρ hρ hA
  -- first moment
  have hmom := hNm P hF N hle hlt hNm' ρ hρ hA
  -- smeared energy versus the site sum
  have hT : pairSum (fun m : ℤ => 1 / √(m : ℝ)) P =
      E (fP P) (fP P) - P.card * Epair (ι 0) - ∑ q ∈ P.offDiag, δ (q.1 - q.2) := by
    rw [(E_fP P).2, pairSum_eq, ← Finset.sum_product' (f := fun a b => Epair (ι (a - b))),
      ← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag _)]
    have hd0 : ∑ q ∈ P.diag, Epair (ι (q.1 - q.2)) = P.card * Epair (ι 0) := by
      rw [Finset.sum_congr rfl fun q hq => by rw [(Finset.mem_diag.mp hq).2, sub_self],
        Finset.sum_const, Finset.diag_card, nsmul_eq_mul]
    rw [hd0, hδdef, Finset.sum_sub_distrib]
    ring
  -- the split of the smeared energy
  set h : K3 → ℝ := fun x => fP P x - gB ρ x with hdef
  have hF' := h_facts P N hlt hF hle ρ hρ hA
  obtain ⟨hfi, hfA⟩ := fP_integral P
  obtain ⟨hgi, hgA⟩ := gB_integral ρ hρ.le
  have hhi : Integrable h := hfi.sub hgi
  have hhm : Measurable h := (measurable_fP P).sub (measurable_gB ρ)
  have hint0 : ∫ x, h x = 0 := by
    rw [hdef, integral_sub hfi hgi, hfA, hgA]; linarith
  have hS : MeasurableSet (Metric.ball (0 : K3) (ρ + 4) \ Metric.ball 0 (ρ - 4)) :=
    Metric.isOpen_ball.measurableSet.diff Metric.isOpen_ball.measurableSet
  have hhS : ∀ y, |h y| ≤ 1 / 2 * (Metric.ball (0 : K3) (ρ + 4) \ Metric.ball 0 (ρ - 4)).indicator 1 y := by
    intro y
    by_cases hy : y ∈ Metric.ball (0 : K3) (ρ + 4) \ Metric.ball 0 (ρ - 4)
    · rw [Set.indicator_of_mem hy]; simpa using (hF' y).1
    · rw [Set.indicator_of_notMem hy]
      simp only [Set.mem_diff, mem_ball_zero_iff, not_and, not_not] at hy
      by_cases h1 : ‖y‖ < ρ + 4
      · have := (hF' y).2.1 (by linarith [hy h1]); simp [hdef, this]
      · have := (hF' y).2.2 (by linarith); simp [hdef, this]
  have Ih : ∀ f : K3 → ℝ, Integrable f →
      Integrable (fun p : K3 × K3 => f p.1 * h p.2 / ‖p.1 - p.2‖) (volume.prod volume) := fun f hf =>
    (coulomb_pairing f h hf hhm _ hS (1 / 2) (32 * π * ρ) (by norm_num) hhS
      (fun x => (shell_pot (ρ - 4) (ρ + 4) (by linarith) (by linarith) x).1)
      (fun x => ((shell_pot (ρ - 4) (ρ + 4) (by linarith) (by linarith) x).2).trans_eq (by ring))).1
  have hfg : fP P = fun x => gB ρ x + h x := by funext x; simp [hdef]
  have hsplit := E_split (gB ρ) h hgi hhi (fun f hf => (E_gB ρ hρ f hf).1) Ih
  rw [← hfg] at hsplit
  -- the volume of `h`
  have hI : ∫ x, |h x| ≤ 1 / 2 * (4 * π / 3 * ((ρ + 4) ^ 3 - (ρ - 4) ^ 3)) := by
    have hfin : ∀ r, volume (Metric.ball (0 : K3) r) ≠ ⊤ := fun r => by
      rw [EuclideanSpace.volume_ball_fin_three]
      exact ENNReal.mul_ne_top (ENNReal.pow_ne_top ENNReal.ofReal_ne_top) ENNReal.ofReal_ne_top
    have hvr : ∀ r, 0 ≤ r → (volume : Measure K3).real (Metric.ball 0 r) = 4 * π / 3 * r ^ 3 := by
      intro r hr
      rw [measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]; ring
    have hind : Integrable (fun y => (1 / 2 : ℝ) * (Metric.ball (0 : K3) (ρ + 4) \ Metric.ball 0 (ρ - 4)).indicator (1 : K3 → ℝ) y) :=
      ((integrable_indicator_iff hS).mpr (integrableOn_const
        (ne_top_of_le_ne_top (hfin (ρ + 4)) (measure_mono Set.diff_subset)))).const_mul _
    calc ∫ x, |h x| ≤ ∫ y, (1 / 2 : ℝ) * (Metric.ball (0 : K3) (ρ + 4) \ Metric.ball 0 (ρ - 4)).indicator (1 : K3 → ℝ) y :=
          integral_mono hhi.abs hind hhS
      _ = _ := by
          rw [integral_const_mul, integral_indicator_one hS,
            measureReal_diff (Metric.ball_subset_ball (by linarith)) Metric.isOpen_ball.measurableSet
              (hfin _), hvr _ (by linarith), hvr _ (by linarith)]
          ring
  have hI' : ∫ x, |h x| ≤ 86 * ρ ^ 2 := by
    have e : (ρ + 4) ^ 3 - (ρ - 4) ^ 3 = 24 * ρ ^ 2 + 128 := by ring
    rw [e] at hI
    have : 128 ≤ 8 * ρ ^ 2 := by nlinarith
    have h1 : π * (24 * ρ ^ 2 + 128) ≤ 4 * (32 * ρ ^ 2) := by
      have := mul_le_mul_of_nonneg_right hpi4 (by positivity : (0 : ℝ) ≤ 24 * ρ ^ 2 + 128)
      nlinarith
    nlinarith
  -- the cross term
  obtain ⟨-, hEhg, hhgi⟩ := E_gB ρ hρ h hhi
  have hfm := fP_moment P
  have hgm := gB_moment ρ hρ.le
  have hhmi : Integrable (fun x => h x * (‖x‖ - ρ)) := by
    have e : (fun x => h x * (‖x‖ - ρ)) = fun x => (fP P x * ‖x‖ - gB ρ x * ‖x‖) - ρ * h x := by
      funext x; simp only [hdef]; ring
    rw [e]; exact (hfm.1.sub hgm.1).sub (hhi.const_mul ρ)
  have hM : ∫ x, h x * (‖x‖ - ρ) = ∑ a ∈ P, ∫ y, ‖ι a + y‖ ∂crossMeasure - π * ρ ^ 4 / 2 := by
    have e : (fun x => h x * (‖x‖ - ρ)) = fun x => (fP P x * ‖x‖ - gB ρ x * ‖x‖) - ρ * h x := by
      funext x; simp only [hdef]; ring
    rw [e, integral_sub (f := fun x => fP P x * ‖x‖ - gB ρ x * ‖x‖) (g := fun x => ρ * h x)
      (hfm.1.sub hgm.1) (hhi.const_mul ρ),
      integral_sub (f := fun x => fP P x * ‖x‖) (g := fun x => gB ρ x * ‖x‖) hfm.1 hgm.1,
      integral_const_mul, hint0, hfm.2, hgm.2]
    ring
  have hcross : |E h (gB ρ) + 2 * π * ρ / 3 * ∫ x, h x * (‖x‖ - ρ)| ≤ 32 * π / 3 * (86 * ρ ^ 2) := by
    have e : E h (gB ρ) + 2 * π * ρ / 3 * ∫ x, h x * (‖x‖ - ρ) =
        ∫ x, (1 / 2 * h x) * (ballPotential ρ ‖x‖ - ballPotential ρ ρ + 4 * π * ρ / 3 * (‖x‖ - ρ)) := by
      have i1 : Integrable (fun x => h x * (1 / 2 * ballPotential ρ ρ)) := hhi.mul_const _
      have i2 : Integrable (fun x => 2 * π * ρ / 3 * (h x * (‖x‖ - ρ))) := hhmi.const_mul _
      have e2 : (fun x => (1 / 2 * h x) * (ballPotential ρ ‖x‖ - ballPotential ρ ρ + 4 * π * ρ / 3 * (‖x‖ - ρ))) =
          fun x => (h x * (1 / 2 * ballPotential ρ ‖x‖) - h x * (1 / 2 * ballPotential ρ ρ)) +
            2 * π * ρ / 3 * (h x * (‖x‖ - ρ)) := by
        funext x; ring
      rw [e2, integral_add (f := fun x => h x * (1 / 2 * ballPotential ρ ‖x‖) - h x * (1 / 2 * ballPotential ρ ρ))
        (g := fun x => 2 * π * ρ / 3 * (h x * (‖x‖ - ρ))) (hhgi.sub i1) i2,
        integral_sub (f := fun x => h x * (1 / 2 * ballPotential ρ ‖x‖))
        (g := fun x => h x * (1 / 2 * ballPotential ρ ρ)) hhgi i1, integral_mul_const, hint0,
        integral_const_mul, hEhg]
      ring
    rw [e]
    refine (abs_integral_le_integral_abs).trans ?_
    have hb : ∀ x, |(1 / 2 * h x) * (ballPotential ρ ‖x‖ - ballPotential ρ ρ + 4 * π * ρ / 3 * (‖x‖ - ρ))|
        ≤ |h x| * (32 * π / 3) := by
      intro x
      by_cases hx : h x = 0
      · simp [hx]
      have hlo : ρ - 4 < ‖x‖ := by
        by_contra hc'; push_neg at hc'; exact hx ((hF' x).2.1 (by linarith))
      have hhi' : ‖x‖ < ρ + 4 := by
        by_contra hc'; push_neg at hc'; exact hx ((hF' x).2.2 hc')
      rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
      have ht := bP_taylor ρ ‖x‖ hρ (norm_nonneg _)
      have hsq : (‖x‖ - ρ) ^ 2 ≤ 16 := by nlinarith
      have : |ballPotential ρ ‖x‖ - ballPotential ρ ρ + 4 * π * ρ / 3 * (‖x‖ - ρ)| ≤ 4 * π / 3 * 16 :=
        ht.trans (mul_le_mul_of_nonneg_left hsq (by positivity))
      have := abs_nonneg (h x)
      nlinarith
    calc ∫ x, |(1 / 2 * h x) * (ballPotential ρ ‖x‖ - ballPotential ρ ρ + 4 * π * ρ / 3 * (‖x‖ - ρ))|
        ≤ ∫ x, |h x| * (32 * π / 3) := by
          refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun x => abs_nonneg _)
            (hhi.abs.mul_const _) (Filter.Eventually.of_forall hb)
      _ = (∫ x, |h x|) * (32 * π / 3) := integral_mul_const _ _
      _ ≤ 86 * ρ ^ 2 * (32 * π / 3) := mul_le_mul_of_nonneg_right hI' (by positivity)
      _ = 32 * π / 3 * (86 * ρ ^ 2) := by ring
  -- assemble
  rw [hT, hsplit, E_gg ρ hρ]
  set M := ∫ x, h x * (‖x‖ - ρ) with hMdef
  set D := ∑ q ∈ P.offDiag, δ (q.1 - q.2) with hDdef
  have hM' : |M - π / 4 * ρ ^ 2| ≤ ε / 12 * ρ ^ 2 := by
    rw [hM]
    have e : ∑ a ∈ P, ∫ y, ‖ι a + y‖ ∂crossMeasure - π * ρ ^ 4 / 2 - π / 4 * ρ ^ 2 =
        ∑ a ∈ P, ∫ y, ‖SiteSum.ι a + y‖ ∂crossMeasure - ρ * P.card + π * ρ ^ 4 / 6 - π / 4 * ρ ^ 2 := by
      rw [hc]; ring
    rw [e]; exact hmom
  have key : 8 * π ^ 2 / 15 * ρ ^ 5 + 2 * E h (gB ρ) + E h h - P.card * Epair (ι 0) - D -
      6 / 5 * (P.card : ℝ) ^ 2 / ρ + (Epair (ι 0) + G + π / 2) * P.card =
      2 * (E h (gB ρ) + 2 * π * ρ / 3 * M) - 4 * π * ρ / 3 * (M - π / 4 * ρ ^ 2) + E h h -
        (D - P.card * G) := by
    rw [hc]; field_simp; ring
  rw [key]
  have hcard3 : 4 / 3 * ρ ^ 3 ≤ (P.card : ℝ) := by
    rw [hc]; exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  have t1 : |2 * (E h (gB ρ) + 2 * π * ρ / 3 * M)| ≤ ε / 6 * P.card := by
    rw [abs_mul, abs_two]
    have h1 : 2 * (32 * π / 3 * (86 * ρ ^ 2)) ≤ 7400 * ρ ^ 2 := by nlinarith [sq_nonneg ρ]
    have h2 : 33300 / ε ≤ ρ := by linarith
    rw [div_le_iff₀ hε] at h2
    have h3 : 7400 * ρ ^ 2 ≤ ε / 6 * (4 / 3 * ρ ^ 3) := by
      have : 33300 * ρ ^ 2 ≤ ρ * ε * ρ ^ 2 := mul_le_mul_of_nonneg_right h2 (sq_nonneg ρ)
      nlinarith [sq_nonneg ρ]
    have h4 : ε / 6 * (4 / 3 * ρ ^ 3) ≤ ε / 6 * P.card := mul_le_mul_of_nonneg_left hcard3 (by positivity)
    linarith
  have t2 : |4 * π * ρ / 3 * (M - π / 4 * ρ ^ 2)| ≤ ε / 6 * P.card := by
    rw [abs_mul, abs_of_pos (by positivity)]
    have h1 : 4 * π * ρ / 3 * |M - π / 4 * ρ ^ 2| ≤ 4 * π * ρ / 3 * (ε / 12 * ρ ^ 2) :=
      mul_le_mul_of_nonneg_left hM' (by positivity)
    have e : 4 * π * ρ / 3 * (ε / 12 * ρ ^ 2) = ε / 6 * (2 * π / 3 * ρ ^ 3) := by ring
    rw [e, ← hc] at h1
    exact h1
  have t3 : |E h h| ≤ ε / 3 * P.card := hsurf
  have t4 : |D - P.card * G| ≤ ε / 3 * P.card := hbulk
  calc _ ≤ |2 * (E h (gB ρ) + 2 * π * ρ / 3 * M)| + |4 * π * ρ / 3 * (M - π / 4 * ρ ^ 2)| +
        |E h h| + |D - P.card * G| := by
        refine (abs_sub _ _).trans (add_le_add_left ?_ _)
        refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
        exact abs_sub _ _
    _ ≤ ε / 6 * P.card + ε / 6 * P.card + ε / 3 * P.card + ε / 3 * P.card := by gcongr
    _ = ε * P.card := by ring

end QOU.FccMadelung
