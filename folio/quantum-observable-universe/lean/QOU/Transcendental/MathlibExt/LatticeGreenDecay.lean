import QOU.Transcendental.MathlibExt.LatticeGreenDecay.HeatIntegral
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.TimeIntegral
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The lattice Green function at long distance

A walk on `ℤ^ι`, `d = card ι ≥ 3`, has finitely many symmetric weighted steps that generate the lattice.
Write its second moment as `∑ w e (e·k)(e·l) = 2 ∑ (T k)_j (T l)_j` with `T` invertible, and let `U` be
the inverse transpose of `T`.  Then for every `v ≠ 0`

`| G(v) − Γ(d/2 − 1) / (4 π^(d/2) |det T|) · |U v|^(2−d) | ≤ C |v|^(−d)`,

with one constant `C` (`green_asymptotic`).  The leading term is the Green function of the continuous
operator `|T k|²` and the relative error is of order `|v|⁻²`.

Proof: the Green function is the time integral of the heat kernel.  The heat kernel is compared with the
Gaussian after a shift of the frequency by `i v / (|v| √t)`, which gives the factor `e^{-2π|v|/√t}`.

Bean qou-okca.

Archimedean step: T3 green_asymptotic

## References
- G. Kozma and E. Schreiber, *An asymptotic expansion for the discrete harmonic potential*,
  arXiv:math/0212156, Theorem 1 (balanced bounded walks, all orders)
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
/-- The time integral of the Gaussian heat kernel is the continuous Green function. -/
theorem gaussHeat_integral (hι : 3 ≤ Fintype.card ι) (T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) (v : ι → ℤ)
    (hn : 0 < sq (U fun i => (v i : ℝ))) :
    IntegrableOn (fun t => gaussHeat T U t v) (Ioi 0) ∧
      ∫ t in Ioi (0 : ℝ), gaussHeat T U t v
        = Gamma (Fintype.card ι / 2 - 1) / (4 * π ^ (Fintype.card ι / 2 : ℝ) * |LinearMap.det T|)
          * sq (U fun i => (v i : ℝ)) ^ (1 - Fintype.card ι / 2 : ℝ) := by
  set n := sq (U fun i => (v i : ℝ))
  set d : ℝ := Fintype.card ι / 2
  have hd : 0 < d - 1 := by
    have : (3 : ℝ) ≤ Fintype.card ι := by exact_mod_cast hι
    simp only [d]; linarith
  obtain ⟨h1, h2⟩ := heat_integral one_pos hd (by positivity : 0 < n / 4)
  have e : ∀ t ∈ Ioi (0 : ℝ), |LinearMap.det T|⁻¹ * (4 * π) ^ (-d)
      * (t ^ (-((d - 1) * 1) - 1) * exp (-(n / 4 * t ^ (-1 : ℝ)))) = gaussHeat T U t v := by
    intro t ht
    have ht : 0 < t := ht
    have e1 : -((d - 1) * 1) - 1 = -d := by ring
    have e2 : -(n / 4 * t ^ (-1 : ℝ)) = -(n / (4 * t)) := by
      rw [rpow_neg_one]; field_simp
    rw [e1, e2, gaussHeat, mul_rpow (by positivity) ht.le]; ring
  constructor
  · exact IntegrableOn.congr_fun (Integrable.const_mul h1 _) e measurableSet_Ioi
  · rw [← setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, h2]
    have e3 : (1 / (n / 4)) ^ (d - 1) = 4 ^ d / 4 * n ^ (1 - d) := by
      rw [one_div_div, div_rpow (by norm_num) hn.le, rpow_sub_one (by norm_num),
        div_eq_mul_inv (_ / _), ← rpow_neg hn.le, neg_sub]
    rw [e3, rpow_neg (by positivity), mul_rpow (by norm_num) pi_pos.le]
    have : (4 : ℝ) ^ d ≠ 0 := by positivity
    field_simp

theorem green_asymptotic (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hw : ∀ e ∈ S, 0 ≤ w e) (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e)
    {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a) (haS : ∀ i, a i ∈ S ∧ 0 < w (a i))
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤)
    {T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)} (hdet : LinearMap.det T ≠ 0)
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j)
    (hU : ∀ v k, ∑ j, U v j * T k j = ∑ j, v j * k j) :
    ∃ C, 0 < C ∧ ∀ v : ι → ℤ, v ≠ 0 →
      |LatticeGreen.green S w v
          - Gamma (Fintype.card ι / 2 - 1) / (4 * π ^ (Fintype.card ι / 2 : ℝ) * |LinearMap.det T|)
            * sq (U fun i => (v i : ℝ)) ^ (1 - Fintype.card ι / 2 : ℝ)|
        ≤ C * sq (fun i => (v i : ℝ)) ^ (-(Fintype.card ι / 2 : ℝ)) := by
  -- the second moment is bounded below
  obtain ⟨B₁, hB₁, hB₁'⟩ := sq_linear_le (LinearMap.equivOfDetNeZero T hdet).symm.toLinearMap
  have hTk : ∀ k, sq k ≤ B₁ * sq (T k) := fun k => by
    have := hB₁' (T k)
    have e : (LinearMap.equivOfDetNeZero T hdet).symm.toLinearMap (T k) = k :=
      (LinearMap.equivOfDetNeZero T hdet).symm_apply_apply k
    rwa [e] at this
  have hM : ∀ k, 2 / B₁ * sq k ≤ ∑ e ∈ S, w e * dot e k ^ 2 := fun k => by
    have e : ∑ e ∈ S, w e * dot e k ^ 2 = 2 * sq (T k) := by
      rw [show sq (T k) = ∑ j, T k j * T k j from Finset.sum_congr rfl fun _ _ => pow_two _, ← hT]
      exact Finset.sum_congr rfl fun _ _ => by rw [pow_two]
    rw [e, div_mul_eq_mul_div, div_le_iff₀ hB₁]
    linarith [hTk k]
  -- `|v|² ≤ B₂ |U v|²`
  obtain ⟨B₂, hB₂, hB₂'⟩ := sq_linear_le T
  have hUv : ∀ x : ι → ℝ, sq x ≤ B₂ * sq (U x) := fun x => by
    have h1 : sq x = ∑ j, U x j * T x j := by
      rw [hU]; exact Finset.sum_congr rfl fun _ _ => pow_two _
    have h2 : sq x ^ 2 ≤ sq (U x) * sq (T x) := by
      rw [h1]; exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _
    have h3 : sq x ^ 2 ≤ sq x * (B₂ * sq (U x)) :=
      h2.trans ((mul_le_mul_of_nonneg_left (hB₂' x) (sq_nonneg' _)).trans_eq (by ring))
    rcases (sq_nonneg' x).eq_or_lt with h0 | h0
    · rw [← h0]; exact mul_nonneg hB₂.le (sq_nonneg' _)
    · exact le_of_mul_le_mul_left (by rwa [pow_two] at h3) h0
  obtain ⟨C₁, hC₁, small⟩ := latticeHeat_small hw hS
  obtain ⟨C₂, hC₂, large⟩ := compare hw hS hgen (by positivity) hM hdet hT hU
  set d : ℝ := Fintype.card ι / 2
  have hd : 0 < d := by
    have : (3 : ℝ) ≤ Fintype.card ι := by exact_mod_cast hι
    simp only [d]; linarith
  set N := Fintype.card ι
  have hNd : (N : ℝ) = 2 * d := by simp only [d]; ring
  set D := |LinearMap.det T|⁻¹ * (4 * π) ^ (-d)
  have hD : 0 < D := by have := abs_pos.2 hdet; positivity
  refine ⟨C₁ * N.factorial + D * ((4 * B₂) ^ d * Gamma d) + C₂ * (2 * Gamma (2 * d)), ?_,
    fun v hv => ?_⟩
  · have := Gamma_pos_of_pos hd
    have := Gamma_pos_of_pos (by linarith : 0 < 2 * d)
    positivity
  set x : ι → ℝ := fun i => (v i : ℝ)
  have hx0 : x ≠ 0 := fun h => hv (funext fun i => by simpa [x] using congrFun h i)
  have hr2 : 0 < sq x := sq_pos hx0
  set n := sq (U x)
  have hn : 0 < n := pos_of_mul_pos_right (hr2.trans_le (hUv x)) hB₂.le
  set r := √(sq x)
  have hr : 0 < r := sqrt_pos.2 hr2
  have hrr : r ^ 2 = sq x := sq_sqrt hr2.le
  -- the shift in the direction of `v`
  have hη : ∀ τ : ℝ, sq (fun i => τ / r * x i) = τ ^ 2 ∧ dot v (fun i => τ / r * x i) = τ * r := by
    intro τ
    constructor
    · have : sq (fun i => τ / r * x i) = (τ / r) ^ 2 * sq x := by
        simp only [sq, mul_pow, Finset.mul_sum]
      rw [this, ← hrr]; field_simp
    · have : dot v (fun i => τ / r * x i) = τ / r * sq x := by
        simp only [dot, sq, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by simp only [x]; ring
      rw [this, ← hrr]; field_simp
  obtain ⟨hGi, hG⟩ := green_eq_time_integral hι hw ha haS v
  obtain ⟨hgi, hg⟩ := gaussHeat_integral hι T U v hn
  obtain ⟨hp1, hp1'⟩ := heat_integral one_pos hd (by positivity : 0 < n / 4)
  obtain ⟨hp2, hp2'⟩ := heat_integral (by norm_num : (0 : ℝ) < 1 / 2) (by positivity : 0 < 2 * d)
    (by positivity : 0 < 2 * π * r)
  set b1 : ℝ → ℝ := (Ioc (0 : ℝ) 1).indicator fun _ => C₁ * exp (-(2 * π * r))
  set b2 : ℝ → ℝ := fun t => t ^ (-(d * 1) - 1) * exp (-(n / 4 * t ^ (-1 : ℝ)))
  set b3 : ℝ → ℝ := fun t => t ^ (-(2 * d * (1 / 2)) - 1) * exp (-(2 * π * r * t ^ (-(1 / 2) : ℝ)))
  have hb1 : IntegrableOn b1 (Ioi 0) := by
    refine Integrable.integrableOn ?_
    rw [integrable_indicator_iff measurableSet_Ioc]
    exact integrableOn_const (by simp)
  have hb1' : ∫ t in Ioi (0 : ℝ), b1 t = C₁ * exp (-(2 * π * r)) := by
    rw [setIntegral_indicator measurableSet_Ioc, inter_eq_right.2 Ioc_subset_Ioi_self,
      setIntegral_const]
    simp [Measure.real]
  have key : ∀ t ∈ Ioi (0 : ℝ),
      ‖(latticeHeat S w t v).re - gaussHeat T U t v‖ ≤ b1 t + D * b2 t + C₂ * b3 t := by
    intro t ht
    have ht : 0 < t := ht
    have hb20 : 0 ≤ b2 t := by positivity
    have hb30 : 0 ≤ b3 t := by positivity
    rcases le_total t 1 with h1 | h1
    · have e1 : b1 t = C₁ * exp (-(2 * π * r)) := 
        indicator_of_mem (show t ∈ Ioc (0 : ℝ) 1 from ⟨ht, h1⟩) _
      have e2 : |(latticeHeat S w t v).re| ≤ b1 t := by
        have := small t ht h1 (fun i => 1 / r * x i) (by rw [(hη 1).1]; norm_num) v
        rw [(hη 1).2, one_mul] at this
        rw [e1]; exact (Complex.abs_re_le_norm _).trans this
      have e3 : |gaussHeat T U t v| ≤ D * b2 t := by
        have h2 : gaussHeat T U t v = D * (t ^ (-d) * exp (-(n / (4 * t)))) := by
          rw [gaussHeat, mul_rpow (by positivity) ht.le]; ring
        have h3 : -(n / 4 * t ^ (-1 : ℝ)) = -(n / (4 * t)) := by rw [rpow_neg_one]; field_simp
        rw [h2, abs_of_nonneg (by positivity)]
        simp only [b2, h3]
        have h4 : t ^ (-d) ≤ t ^ (-(d * 1) - 1) := rpow_le_rpow_of_exponent_ge ht h1 (by linarith)
        exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h4 (exp_pos _).le) hD.le
      calc _ ≤ |(latticeHeat S w t v).re| + |gaussHeat T U t v| := abs_sub _ _
        _ ≤ b1 t + D * b2 t := add_le_add e2 e3
        _ ≤ _ := le_add_of_nonneg_right (by positivity)
    · have e1 : 0 ≤ b1 t := indicator_nonneg (fun _ _ => by positivity) _
      have hs : (t ^ (-(1 / 2) : ℝ)) ^ 2 = t⁻¹ := by
        rw [← rpow_natCast, ← rpow_mul ht.le]; norm_num [rpow_neg_one]
      have h2 := large t h1 (fun i => t ^ (-(1 / 2) : ℝ) / r * x i)
        (by rw [(hη _).1, hs, mul_inv_cancel₀ ht.ne']) v
      rw [(hη _).2] at h2
      have h3 : (latticeHeat S w t v).re - gaussHeat T U t v
          = (latticeHeat S w t v - gaussHeat T U t v).re := by simp
      have h4 : C₂ * t ^ (-d - 1) * exp (-(2 * π * (t ^ (-(1 / 2) : ℝ) * r))) = C₂ * b3 t := by
        have h5 : -(2 * d * (1 / 2)) - 1 = -d - 1 := by ring
        simp only [b3, h5]
        rw [mul_assoc, show 2 * π * (t ^ (-(1 / 2) : ℝ) * r) = 2 * π * r * t ^ (-(1 / 2) : ℝ) by ring]
      rw [h3]
      calc _ ≤ C₂ * b3 t := ((Complex.abs_re_le_norm _).trans h2).trans_eq h4
        _ ≤ _ := le_add_of_nonneg_left (by positivity)
  rw [hG, ← hg, ← integral_sub hGi hgi, ← Real.norm_eq_abs]
  have h12 : IntegrableOn (fun t => b1 t + D * b2 t) (Ioi 0) := hb1.add (hp1.const_mul D)
  have hsum : IntegrableOn (fun t => b1 t + D * b2 t + C₂ * b3 t) (Ioi 0) :=
    h12.add (hp2.const_mul C₂)
  refine (norm_integral_le_of_norm_le hsum ((ae_restrict_iff' measurableSet_Ioi).2
    (Filter.Eventually.of_forall key))).trans ?_
  have hval : ∫ t in Ioi (0 : ℝ), (b1 t + D * b2 t + C₂ * b3 t)
      = C₁ * exp (-(2 * π * r)) + D * ((1 / (n / 4)) ^ d * Gamma d)
        + C₂ * (2 * ((1 / (2 * π * r)) ^ (2 * d) * Gamma (2 * d))) := by
    rw [integral_add h12 (hp2.const_mul C₂),
      integral_add hb1 (hp1.const_mul D), hb1', integral_const_mul, integral_const_mul, hp1', hp2']
    norm_num
  refine hval.trans_le ?_
  have hrd : sq x ^ (-d) = (1 / r) ^ (2 * d) := by
    rw [← hrr, ← rpow_natCast, ← rpow_mul hr.le, one_div, inv_rpow hr.le, ← rpow_neg hr.le]
    congr 1; push_cast; ring
  have t1 : exp (-(2 * π * r)) ≤ N.factorial * sq x ^ (-d) := by
    have h1 := Real.pow_div_factorial_le_exp (2 * π * r) (by positivity) N
    have h2 : r ^ N ≤ (2 * π * r) ^ N := by
      gcongr; nlinarith [pi_gt_three]
    have h3 : (1 / r) ^ (2 * d) = (r ^ N)⁻¹ := by
      rw [← hNd, rpow_natCast, one_div, inv_pow]
    rw [hrd, h3, exp_neg, inv_le_comm₀ (exp_pos _) (by positivity), mul_inv, inv_inv]
    calc (N.factorial : ℝ)⁻¹ * r ^ N ≤ (N.factorial : ℝ)⁻¹ * (2 * π * r) ^ N := by gcongr
      _ = (2 * π * r) ^ N / N.factorial := by ring
      _ ≤ _ := h1
  have t2 : (1 / (n / 4)) ^ d ≤ (4 * B₂) ^ d * sq x ^ (-d) := by
    rw [rpow_neg hr2.le, ← inv_rpow hr2.le, ← mul_rpow (by positivity) (by positivity)]
    refine rpow_le_rpow (by positivity) ?_ hd.le
    rw [one_div_div, div_le_iff₀ hn, mul_assoc, mul_assoc, ← div_eq_inv_mul]
    have := hUv x
    have h5 : 1 ≤ B₂ * (n / sq x) := by rw [← mul_div_assoc, le_div_iff₀ hr2, one_mul]; exact this
    linarith
  have t3 : (1 / (2 * π * r)) ^ (2 * d) ≤ sq x ^ (-d) := by
    rw [hrd]
    refine rpow_le_rpow (by positivity) ?_ (by positivity)
    exact one_div_le_one_div_of_le hr (by nlinarith [pi_gt_three])
  have g1 := (Gamma_pos_of_pos hd).le
  have g2 := (Gamma_pos_of_pos (by linarith : 0 < 2 * d)).le
  calc _ ≤ C₁ * (N.factorial * sq x ^ (-d)) + D * ((4 * B₂) ^ d * sq x ^ (-d) * Gamma d)
        + C₂ * (2 * (sq x ^ (-d) * Gamma (2 * d))) := by gcongr
    _ = _ := by ring

end LatticeGreenDecay
