import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle

/-!
# Functions of the size `1/ρ` near an axis

`Bd K f`: the function `f` is bounded on `K`, outside the axis. `Po K f`: it is at most a multiple of `1/ρ` there, where `ρ` is the distance
to the axis.

Archimedean step: T3 po_angleForm
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

/-- Bounded on `K` outside the axis. -/
def Bd (K : Set (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → E) : Prop := ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ K, axisSq y ≠ 0 → ‖f y‖ ≤ C

/-- At most a multiple of `1/ρ` on `K` outside the axis. -/
def Po (K : Set (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → E) : Prop := ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ K, axisSq y ≠ 0 → ‖f y‖ ≤ C * (√(axisSq y))⁻¹

theorem Bd.add (hf : Bd K f) (hg : Bd K g) : Bd K fun y => f y + g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C + C', add_nonneg h0 h0', fun y hy h1 => (norm_add_le _ _).trans (add_le_add (h y hy h1) (h' y hy h1))⟩

theorem Bd.neg (hf : Bd K f) : Bd K fun y => -f y := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [norm_neg]; exact h y hy h1⟩

theorem Bd.sub (hf : Bd K f) (hg : Bd K g) : Bd K fun y => f y - g y := by simpa only [sub_eq_add_neg] using hf.add hg.neg

theorem Bd.mul (hf : Bd K f) (hg : Bd K g) : Bd K fun y => f y * g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C * C', mul_nonneg h0 h0', fun y hy h1 => (norm_mul_le _ _).trans (mul_le_mul (h y hy h1) (h' y hy h1) (norm_nonneg _) h0)⟩

theorem Bd.const (c : E) : Bd K fun _ => c := ⟨‖c‖, norm_nonneg _, fun _ _ _ => le_rfl⟩

theorem Bd.of_continuousOn (hK : IsCompact K) (h : ContinuousOn f K) : Bd K f := by
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn h
  exact ⟨max C 0, le_max_right _ _, fun y hy _ => (hC y hy).trans (le_max_left _ _)⟩

theorem Po.add (hf : Po K f) (hg : Po K g) : Po K fun y => f y + g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C + C', add_nonneg h0 h0', fun y hy h1 => (norm_add_le _ _).trans ((add_le_add (h y hy h1) (h' y hy h1)).trans_eq (add_mul _ _ _).symm)⟩

theorem Po.neg (hf : Po K f) : Po K fun y => -f y := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [norm_neg]; exact h y hy h1⟩

theorem Po.sub (hf : Po K f) (hg : Po K g) : Po K fun y => f y - g y := by simpa only [sub_eq_add_neg] using hf.add hg.neg

theorem Bd.mul_po (hf : Bd K f) (hg : Po K g) : Po K fun y => f y * g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C * C', mul_nonneg h0 h0', fun y hy h1 => (norm_mul_le _ _).trans
    ((mul_le_mul (h y hy h1) (h' y hy h1) (norm_nonneg _) h0).trans_eq (mul_assoc _ _ _).symm)⟩

theorem Po.mul_bd (hf : Po K f) (hg : Bd K g) : Po K fun y => f y * g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C * C', mul_nonneg h0 h0', fun y hy h1 => (norm_mul_le _ _).trans
    ((mul_le_mul (h y hy h1) (h' y hy h1) (norm_nonneg _) (by positivity)).trans_eq (by ring))⟩

/-- A bounded function is at most a multiple of `1/ρ` on a compact set. -/
theorem Bd.po (hK : IsCompact K) (hf : Bd K f) : Po K f := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨R, hR⟩ := hK.exists_bound_of_continuousOn (f := fun y => √(axisSq y)) continuous_axisSq.sqrt.continuousOn
  refine ⟨C * |R|, by positivity, fun y hy h1 => (h y hy h1).trans ?_⟩
  have h2 : 0 < √(axisSq y) := Real.sqrt_pos.2 ((axisSq_nonneg y).lt_of_ne' h1)
  have h3 : √(axisSq y) ≤ |R| := (le_abs_self _).trans ((hR y hy).trans (le_abs_self _))
  rw [mul_assoc]
  exact le_mul_of_one_le_right h0 (by rw [← div_eq_mul_inv, one_le_div h2]; exact h3)

theorem Po.ofReal {f : (Fin 3 → ℝ) → ℝ} (hf : Po K f) : Po K fun y => (f y : ℂ) := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [Complex.norm_real]; exact h y hy h1⟩

theorem Bd.ofReal {f : (Fin 3 → ℝ) → ℝ} (hf : Bd K f) : Bd K fun y => (f y : ℂ) := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [Complex.norm_real]; exact h y hy h1⟩

theorem Bd.re {f : (Fin 3 → ℝ) → ℂ} (hf : Bd K f) : Bd K fun y => (f y).re := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => (Complex.abs_re_le_norm _).trans (h y hy h1)⟩

theorem Bd.im {f : (Fin 3 → ℝ) → ℂ} (hf : Bd K f) : Bd K fun y => (f y).im := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => (Complex.abs_im_le_norm _).trans (h y hy h1)⟩

/-- **The derivative of the angle has the size `1/ρ`.** -/
theorem po_angleForm (K : Set (Fin 3 → ℝ)) (k : Fin 3) : Po K fun y => angleForm y k := by
  refine ⟨1, zero_le_one, fun y _ h1 => ?_⟩
  have h2 : 0 < axisSq y := (axisSq_nonneg y).lt_of_ne' h1
  have h3 : 0 < √(axisSq y) := Real.sqrt_pos.2 h2
  have key : ∀ t : ℝ, t ^ 2 ≤ axisSq y → |t / axisSq y| ≤ 1 * (√(axisSq y))⁻¹ := fun t ht => by
    rw [abs_div, abs_of_pos h2, one_mul, div_le_iff₀ h2]
    refine (Real.abs_le_sqrt ht).trans_eq ?_
    rw [eq_inv_mul_iff_mul_eq₀ h3.ne']; exact Real.mul_self_sqrt h2.le
  rw [Real.norm_eq_abs]
  fin_cases k
  · show |(0 : ℝ)| ≤ _; rw [abs_zero]; positivity
  · exact key _ (by rw [axisSq, neg_sq]; exact le_add_of_nonneg_left (sq_nonneg _))
  · exact key _ (by rw [axisSq]; exact le_add_of_nonneg_right (sq_nonneg _))

end QOU.HyperbolicVolume.Neumann
