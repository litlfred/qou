import QOU.Transcendental.HyperbolicVolume.Height
import QOU.Transcendental.HyperbolicVolume.FanSigns
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

set_option autoImplicit false

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

/-- The cross product `a × b = Im(ā b)`, twice the signed area of the triangle `(0, a, b)`. -/
def cross (a b : ℂ) : ℝ := (conj a * b).im

theorem cross_eq (a b : ℂ) : cross a b = a.re * b.im - a.im * b.re := by
  simp [cross, mul_im]; ring

/-- `w ↦ a × w` as a real-linear map. -/
noncomputable def crossL (a : ℂ) : ℂ →ₗ[ℝ] ℝ where
  toFun := cross a
  map_add' x y := by simp only [cross_eq, add_re, add_im]; ring
  map_smul' r x := by simp only [cross_eq, smul_re, smul_im, smul_eq_mul, RingHom.id_apply]; ring

/-- A line `{w | a × (w − b) = 0}` (`a ≠ 0`) is Lebesgue-null. -/
theorem volume_line {a : ℂ} (ha : a ≠ 0) (b : ℂ) :
    volume {w : ℂ | cross a (w - b) = 0} = 0 := by
  let s : AffineSubspace ℝ ℂ := AffineSubspace.mk' b (LinearMap.ker (crossL a))
  have hs : (s : Set ℂ) = {w : ℂ | cross a (w - b) = 0} := by
    ext w; simp [s, AffineSubspace.mem_mk', crossL]
  have hne : s ≠ ⊤ := by
    intro h
    have hmem : b + I * a ∈ s := h ▸ AffineSubspace.mem_top ℝ ℂ _
    have : cross a (b + I * a - b) = 0 := by
      have h2 : b + I * a ∈ (s : Set ℂ) := hmem
      rw [hs] at h2; exact h2
    rw [add_sub_cancel_left, cross_eq] at this
    simp only [mul_im, mul_re, I_re, I_im, zero_mul, one_mul, zero_sub, zero_add] at this
    have : a.re ^ 2 + a.im ^ 2 = 0 := by nlinarith
    apply ha
    apply Complex.ext <;> simp <;> nlinarith [sq_nonneg a.re, sq_nonneg a.im]
  rw [← hs]; exact Measure.addHaar_affineSubspace volume s hne

theorem cross_mul_mul (z a b : ℂ) : cross (z * a) (z * b) = normSq z * cross a b := by
  simp only [cross, map_mul]
  have : conj z * conj a * (z * b) = (conj z * z) * (conj a * b) := by ring
  rw [this, Complex.conj_mul', ← Complex.ofReal_pow, Complex.im_ofReal_mul,
    Complex.normSq_eq_norm_sq]

theorem cross_sub_left (a b c : ℂ) : cross (a - b) c = cross a c - cross b c := by
  simp only [cross_eq, sub_re, sub_im]; ring

theorem cross_sub_right (a b c : ℂ) : cross a (b - c) = cross a b - cross a c := by
  simp only [cross_eq, sub_re, sub_im]; ring

/-- The closed triangle `(o, v_i, v_j)`, as three closed half-planes. -/
def closedFan (o vi vj : ℂ) : Set ℂ :=
  {w | 0 ≤ cross (vi - o) (w - o) ∧ cross (vj - o) (w - o) ≤ 0 ∧ 0 ≤ cross (vj - vi) (w - vi)}

/-- The closed fan with apex `o` and base `o + R e^{iα}`, `o + R e^{i(α+2θ)}` is the image of the
standard fan triangle under `u ↦ o + R e^{i(α+θ)} u`. -/
theorem mem_closedFan_image_iff {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2)
    (u : ℂ) :
    o + (R * exp ((α + θ : ℝ) * I)) * u ∈
        closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) ↔
      u ∈ fanTri θ := by
  set c : ℂ := R * exp ((α + θ : ℝ) * I)
  have hvi : (R : ℂ) * exp ((α : ℝ) * I) = c * exp ((-θ : ℝ) * I) := by
    simp only [c, mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
  have hvj : (R : ℂ) * exp ((α + 2 * θ : ℝ) * I) = c * exp ((θ : ℝ) * I) := by
    simp only [c, mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
  have hc : normSq c = R ^ 2 := by
    simp only [c, map_mul, Complex.normSq_eq_norm_sq,
      Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_eq_abs, sq_abs]; ring
  have hsθ : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have hR2 : 0 < R ^ 2 := by positivity
  have e1 : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + c * u) - o)
      = R ^ 2 * (Real.cos θ * u.im + Real.sin θ * u.re) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, hvi, cross_mul_mul, hc, cross_eq]
    rw [show ((-θ : ℝ) : ℂ) * I = ((-θ : ℝ) : ℂ) * I from rfl, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, Real.cos_neg, Real.sin_neg]; ring
  have e2 : cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o) ((o + c * u) - o)
      = R ^ 2 * (Real.cos θ * u.im - Real.sin θ * u.re) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, hvj, cross_mul_mul, hc, cross_eq,
      Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  have e3 : cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - (o + R * exp ((α : ℝ) * I)))
      ((o + c * u) - (o + R * exp ((α : ℝ) * I)))
      = 2 * R ^ 2 * Real.sin θ * (Real.cos θ - u.re) := by
    rw [add_sub_add_left_eq_sub, add_sub_add_left_eq_sub, hvi, hvj, ← mul_sub, ← mul_sub,
      cross_mul_mul, hc, cross_eq]
    simp only [sub_re, sub_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im,
      Real.cos_neg, Real.sin_neg]
    ring
  have ht : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  simp only [closedFan, mem_setOf_eq, e1, e2, e3, fanTri]
  have key : |u.im| ≤ u.re * Real.tan θ ↔
      0 ≤ Real.cos θ * u.im + Real.sin θ * u.re ∧ Real.cos θ * u.im - Real.sin θ * u.re ≤ 0 := by
    rw [ht, mul_div_assoc', le_div_iff₀ hcθ, ← abs_of_pos hcθ, ← abs_mul, abs_of_pos hcθ, abs_le]
    constructor
    · rintro ⟨a, b⟩; constructor <;> linarith
    · rintro ⟨a, b⟩; constructor <;> linarith
  rw [key]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · by_contra hc; push_neg at hc; nlinarith
    · by_contra hc; push_neg at hc; nlinarith
    · by_contra hc; push_neg at hc; nlinarith [mul_pos hR2 hsθ]
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨by positivity, ?_, ?_⟩
    · nlinarith
    · have := mul_pos hR2 hsθ; nlinarith

theorem closedFan_eq_image {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2) :
    closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I))
      = (fun u => o + (R * exp ((α + θ : ℝ) * I)) * u) '' fanTri θ := by
  have hc : (R : ℂ) * exp ((α + θ : ℝ) * I) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)
  ext w
  constructor
  · intro hw
    refine ⟨(w - o) / (R * exp ((α + θ : ℝ) * I)), ?_, ?_⟩
    · rw [← mem_closedFan_image_iff hR h0 hθ (α := α)]
      rwa [mul_div_cancel₀ _ hc, add_sub_cancel]
    · simp only; rw [mul_div_cancel₀ _ hc, add_sub_cancel]
  · rintro ⟨u, hu, rfl⟩
    exact (mem_closedFan_image_iff hR h0 hθ u).mpr hu

theorem norm_R_exp {R : ℝ} (hR : 0 < R) (x : ℝ) : ‖(R : ℂ) * exp ((x : ℝ) * I)‖ = R := by
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR,
    mul_one]

/-- The edge function in terms of the spoke functions: `e_ij = s_j − s_i + K_ij`. -/
theorem cross_edge (o vi vj w : ℂ) :
    cross (vj - vi) (w - vi)
      = cross (vj - o) (w - o) - cross (vi - o) (w - o) + cross (vi - o) (vj - o) := by
  simp only [cross_eq, sub_re, sub_im]; ring

/-- The linear relation between the three spoke functions. -/
theorem cross_relation (a b c w : ℂ) :
    cross b c * cross a w + cross c a * cross b w + cross a b * cross c w = 0 := by
  simp only [cross_eq]; ring

theorem cross_exp {R : ℝ} (x y : ℝ) :
    cross ((R : ℂ) * exp ((x : ℝ) * I)) ((R : ℂ) * exp ((y : ℝ) * I)) = R ^ 2 * Real.sin (y - x) := by
  rw [cross_eq]
  simp only [mul_re, mul_im, ofReal_re, ofReal_im, zero_mul, sub_zero, add_zero,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Real.sin_sub]
  ring

end QOU.HyperbolicVolume
