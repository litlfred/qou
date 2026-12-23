import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# The symbol of a symmetric walk on `ℤ^d`

The symbol `ψ` vanishes on the zone only at the origin and is at least a multiple of `|θ|²`
(`symb_lower`). Hence the heat kernel at the origin is at most `C t^(-d/2)` (`heat_zero_le`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The sum of squares. -/
def sq (θ : ι → ℝ) : ℝ := ∑ i, θ i ^ 2

@[fun_prop] theorem continuous_sq : Continuous (sq (ι := ι)) := by unfold sq; fun_prop

theorem sq_nonneg' (θ : ι → ℝ) : 0 ≤ sq θ := Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem sq_le (θ : ι → ℝ) : sq θ ≤ Fintype.card ι * ‖θ‖ ^ 2 := by
  rw [sq, ← nsmul_eq_mul, ← Finset.card_univ]
  refine Finset.sum_le_card_nsmul _ _ _ fun i _ => ?_
  rw [← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) (norm_le_pi_norm θ i) 2

/-- The Gaussian integral in `d` variables. -/
theorem integral_gauss {b : ℝ} (hb : 0 < b) :
    Integrable (fun θ : ι → ℝ => exp (-(b * sq θ))) ∧
      ∫ θ : ι → ℝ, exp (-(b * sq θ)) = √(π / b) ^ Fintype.card ι := by
  have e : (fun θ : ι → ℝ => exp (-(b * sq θ))) = fun θ => ∏ i, exp (-b * θ i ^ 2) := by
    funext θ; rw [← exp_sum, sq, Finset.mul_sum, ← Finset.sum_neg_distrib]; simp
  rw [e]
  refine ⟨Integrable.fintype_prod fun _ => integrable_exp_neg_mul_sq hb, ?_⟩
  rw [volume_pi, integral_fintype_prod_eq_pow (fun x : ℝ => exp (-b * x ^ 2)), integral_gaussian]

namespace Walk

variable (W : Walk ι)

theorem dot_smul (y : ι → ℤ) (c : ℝ) (θ : ι → ℝ) : dot y (c • θ) = c * dot y θ := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem quad_smul (c : ℝ) (θ : ι → ℝ) : W.quad (c • θ) = c ^ 2 * W.quad θ := by
  simp only [quad, dot_smul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

omit [Fintype ι] in
/-- A property of the steps that passes to sums and negatives holds for all lattice vectors. -/
theorem forall_of_support (P : AddSubgroup (ι → ℤ)) (h : ∀ y ∈ W.w.support, y ∈ P) (y : ι → ℤ) :
    y ∈ P := by
  have : AddSubgroup.closure (W.w.support : Set (ι → ℤ)) ≤ P := (AddSubgroup.closure_le _).2 h
  rw [W.gen] at this
  exact this trivial

omit [Fintype ι] in
theorem w_pos {y : ι → ℤ} (hy : y ∈ W.w.support) : 0 < W.w y :=
  (W.nonneg y).lt_of_ne' (Finsupp.mem_support_iff.1 hy)

theorem dot_single [DecidableEq ι] (i : ι) (θ : ι → ℝ) :
    dot (Pi.single i 1 : ι → ℤ) θ = θ i := by
  simp [dot, Pi.single_apply]

theorem quad_pos [DecidableEq ι] {θ : ι → ℝ} (h : θ ≠ 0) : 0 < W.quad θ := by
  refine (W.quad_nonneg θ).lt_of_ne' fun h0 => h ?_
  rw [quad, Finset.sum_eq_zero_iff_of_nonneg
    fun y _ => mul_nonneg (W.nonneg y) (sq_nonneg _)] at h0
  have h1 := W.forall_of_support
    { carrier := {y | dot y θ = 0}
      zero_mem' := by simp [dot]
      add_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq, dot, Pi.add_apply, Int.cast_add, add_mul,
          Finset.sum_add_distrib] at ha hb ⊢
        rw [ha, hb, add_zero]
      neg_mem' := fun {a} ha => by
        simp only [Set.mem_setOf_eq] at ha ⊢
        rw [dot_neg, ha, neg_zero] }
    (fun y hy => by simpa [(W.w_pos hy).ne'] using h0 y hy)
  funext i
  exact (dot_single i θ).symm.trans (h1 _)

theorem symb_pos [DecidableEq ι] {θ : ι → ℝ} (hθ : θ ∈ zone ι) (h : θ ≠ 0) : 0 < W.symb θ := by
  refine (W.symb_nonneg θ).lt_of_ne' fun h0 => h ?_
  rw [symb, Finset.sum_eq_zero_iff_of_nonneg
    fun y _ => mul_nonneg (W.nonneg y) (by linarith [cos_le_one (dot y θ)])] at h0
  have h1 := W.forall_of_support
    { carrier := {y | ∃ n : ℤ, n * (2 * π) = dot y θ}
      zero_mem' := ⟨0, by simp [dot]⟩
      add_mem' := fun {a b} ⟨m, hm⟩ ⟨n, hn⟩ => ⟨m + n, by
        rw [Int.cast_add, add_mul, hm, hn]
        simp only [dot, Pi.add_apply, Int.cast_add, add_mul, Finset.sum_add_distrib]⟩
      neg_mem' := fun {a} ⟨m, hm⟩ => ⟨-m, by rw [dot_neg, ← hm]; push_cast; ring⟩ }
    (fun y hy => (cos_eq_one_iff _).1 (by
      have := (mul_eq_zero.1 (h0 y hy)).resolve_left (W.w_pos hy).ne'
      linarith))
  funext i
  obtain ⟨n, hn⟩ := h1 (Pi.single i 1)
  rw [dot_single] at hn
  have h2 := hθ i trivial
  rw [← hn] at h2
  have h3 : |(n : ℝ)| < 1 := by
    rw [abs_lt]; constructor <;> nlinarith [h2.1, h2.2, pi_pos]
  have h4 : n = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h3)
  rw [← hn, h4]; simp

omit [Fintype ι] in
/-- A continuous function that is positive on a compact set is bounded below by a constant. -/
theorem exists_pos_le {K : Set (ι → ℝ)} (hK : IsCompact K) {f : (ι → ℝ) → ℝ} (hf : Continuous f)
    (h : ∀ θ ∈ K, 0 < f θ) : ∃ c > 0, ∀ θ ∈ K, c ≤ f θ := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨1, one_pos, by simp⟩
  · obtain ⟨a, ha, hm⟩ := hK.exists_isMinOn hn hf.continuousOn
    exact ⟨f a, h a ha, fun θ hθ => hm hθ⟩

theorem quad_lower [DecidableEq ι] : ∃ c > 0, ∀ θ, c * ‖θ‖ ^ 2 ≤ W.quad θ := by
  obtain ⟨c, hc, h⟩ := exists_pos_le (isCompact_sphere (0 : ι → ℝ) 1) W.continuous_quad
    fun θ hθ => W.quad_pos (by rintro rfl; simp at hθ)
  refine ⟨c, hc, fun θ => ?_⟩
  rcases eq_or_ne θ 0 with rfl | h0
  · simp [quad, dot]
  have hn : ‖θ‖ ≠ 0 := norm_ne_zero_iff.2 h0
  have h1 := h (‖θ‖⁻¹ • θ) (by simp [norm_smul, hn])
  rw [quad_smul] at h1
  have h2 := mul_le_mul_of_nonneg_right h1 (sq_nonneg ‖θ‖)
  rwa [mul_right_comm, ← mul_pow, inv_mul_cancel₀ hn, one_pow, one_mul] at h2

theorem abs_dot_le (y : ι → ℤ) (θ : ι → ℝ) : |dot y θ| ≤ (∑ i, |(y i : ℝ)|) * ‖θ‖ := by
  rw [dot, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (norm_le_pi_norm θ i) (abs_nonneg _)

/-- Near the origin the symbol is at least a multiple of the quadratic form. -/
theorem symb_ge_quad : ∃ δ > 0, ∀ θ : ι → ℝ, ‖θ‖ ≤ δ → 2 / π ^ 2 * W.quad θ ≤ W.symb θ := by
  set M := ∑ y ∈ W.w.support, ∑ i, |(y i : ℝ)| with hM
  have hM0 : 0 ≤ M := by positivity
  refine ⟨π / (M + 1), by positivity, fun θ hθ => ?_⟩
  rw [quad, symb, Finset.mul_sum]
  refine Finset.sum_le_sum fun y hy => ?_
  rw [mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ (W.nonneg y)
  have h1 : |dot y θ| ≤ π := by
    refine (abs_dot_le y θ).trans ?_
    have h2 : ∑ i, |(y i : ℝ)| ≤ M + 1 := (Finset.single_le_sum
      (f := fun y : ι → ℤ => ∑ i, |(y i : ℝ)|) (fun _ _ => by positivity) hy).trans (by linarith)
    calc _ ≤ (M + 1) * (π / (M + 1)) := mul_le_mul h2 hθ (norm_nonneg _) (by positivity)
      _ = π := by field_simp
  linarith [cos_le_one_sub_mul_cos_sq h1]

/-- **The symbol is at least a multiple of `|θ|²` on the zone.** -/
theorem symb_lower [DecidableEq ι] : ∃ c > 0, ∀ θ ∈ zone ι, c * sq θ ≤ W.symb θ := by
  obtain ⟨c, hc, h⟩ := W.quad_lower
  obtain ⟨δ, hδ, hs⟩ := W.symb_ge_quad
  have hK : IsCompact (zone ι ∩ {θ | δ ≤ ‖θ‖}) :=
    isCompact_zone.inter_right (isClosed_le continuous_const continuous_norm)
  obtain ⟨m, hm, hm'⟩ := exists_pos_le hK W.continuous_symb fun θ hθ =>
    W.symb_pos hθ.1 (by rintro rfl; have := hθ.2; simp at this; linarith)
  set D : ℝ := Fintype.card ι + 1
  have hD : 0 < D := by positivity
  have hsq (θ : ι → ℝ) : sq θ ≤ D * ‖θ‖ ^ 2 :=
    (sq_le θ).trans (mul_le_mul_of_nonneg_right (by simp [D]) (sq_nonneg _))
  refine ⟨min (2 / π ^ 2 * c / D) (m / (D * π ^ 2)), by positivity, fun θ hθ => ?_⟩
  rcases le_total ‖θ‖ δ with h1 | h1
  · calc _ ≤ 2 / π ^ 2 * c / D * (D * ‖θ‖ ^ 2) :=
        mul_le_mul (min_le_left _ _) (hsq θ) (sq_nonneg' θ) (by positivity)
      _ = 2 / π ^ 2 * (c * ‖θ‖ ^ 2) := by field_simp
      _ ≤ 2 / π ^ 2 * W.quad θ := mul_le_mul_of_nonneg_left (h θ) (by positivity)
      _ ≤ _ := hs θ h1
  · have h2 : ‖θ‖ ≤ π := (pi_norm_le_iff_of_nonneg pi_pos.le).2 fun i =>
      abs_le.2 (hθ i trivial)
    calc _ ≤ m / (D * π ^ 2) * (D * π ^ 2) :=
        mul_le_mul (min_le_right _ _) ((hsq θ).trans (mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (norm_nonneg _) h2 2) hD.le)) (sq_nonneg' θ) (by positivity)
      _ = m := by field_simp
      _ ≤ _ := hm' θ ⟨hθ, h1⟩

theorem heat_zero_nonneg (t : ℝ) : 0 ≤ W.heat t 0 := by
  rw [heat]
  refine mul_nonneg (by positivity) (setIntegral_nonneg measurableSet_zone fun θ _ => ?_)
  simp [dot]; positivity

theorem volume_zone : volume.real (zone ι) = (2 * π) ^ Fintype.card ι := by
  rw [zone, measureReal_def, volume_pi_pi]
  simp [ENNReal.toReal_ofReal pi_pos.le, ← two_mul]

theorem heat_zero_le_one {t : ℝ} (ht : 0 ≤ t) : W.heat t 0 ≤ 1 := by
  have h : ∫ θ in zone ι, exp (-(t * W.symb θ)) * cos (dot (0 : ι → ℤ) θ) ≤
      ∫ _ in zone ι, (1 : ℝ) := by
    refine setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) (integrableOn_const isCompact_zone.measure_lt_top.ne) measurableSet_zone
      fun θ _ => ?_
    simp [dot]; exact mul_nonneg ht (W.symb_nonneg θ)
  rw [setIntegral_const, volume_zone, smul_eq_mul, mul_one] at h
  rw [heat, inv_mul_le_iff₀ (by positivity), mul_one]
  exact h

/-- **The heat kernel at the origin decays like `t^(-d/2)`.** -/
theorem heat_zero_le [DecidableEq ι] :
    ∃ C > 0, ∀ t > 0, W.heat t 0 ≤ C * √(t⁻¹) ^ Fintype.card ι := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  refine ⟨((2 * π) ^ Fintype.card ι)⁻¹ * √(π / c) ^ Fintype.card ι, by positivity,
    fun t ht => ?_⟩
  obtain ⟨hi, hv⟩ := integral_gauss (ι := ι) (mul_pos ht hc)
  rw [heat, mul_assoc, ← mul_pow, ← sqrt_mul (by positivity),
    show π / c * t⁻¹ = π / (t * c) by field_simp, ← hv]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  refine (setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) hi.integrableOn measurableSet_zone fun θ hθ => ?_).trans
      (setIntegral_le_integral hi (ae_of_all _ fun _ => (exp_pos _).le))
  simp only [dot, Pi.zero_apply, Int.cast_zero, zero_mul, Finset.sum_const_zero, cos_zero, mul_one]
  rw [exp_le_exp, mul_assoc]
  exact neg_le_neg (mul_le_mul_of_nonneg_left (h θ hθ) ht.le)

end Walk

end LatticeWalk.Decay
