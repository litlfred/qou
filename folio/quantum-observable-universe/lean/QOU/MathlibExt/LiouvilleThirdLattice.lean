import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lattice coordinates and integer-power windows for Liouville's third theorem

**Algebraic part, moved out of `QOU.Transcendental.MathlibExt.LiouvilleThird`** and its chain
module `LiouvilleThird.NormExpTwoPiIMul` (per-theorem transcendental strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace
(`LiouvilleThird`).

* For periods `ω₁ ≠ 0`, `ω₂` with `Im(ω₂/ω₁) ≠ 0`, the coordinates `sc`, `tc` write
  `z = sc z · ω₁ + tc z · ω₂` (`decomp`), and they read back the coefficients of a lattice
  combination (`sc_lin`, `tc_lin`). The reduction `red` modulo the lattice is
  `z ↦ fract(sc z)·ω₁ + fract(tc z)·ω₂` (`red_eq`) and is invariant under lattice translations
  (`red_add`). This is linear algebra of `ℂ` over `ℝ`; the proofs use no `field_simp`.
* `zpow_eq_zero_of_bounds`: two numbers in the same window `(ρ, Pρ)` differ by no nonzero integer
  power of `P > 1`; `exists_zpow_window`: every positive number is moved into the window
  `(ρ, Pρ]` by an integer power of `P` (the archimedean property of `ℝ`, with no limit).

The meromorphic and analytic part of the proof (divisors, the annulus argument principle, the
pull-back along `exp`) stays in the transcendental modules.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace LiouvilleThird

section Coords

variable (ω₁ ω₂ : ℂ)

/-- Second lattice coordinate: `z = s ω₁ + t ω₂` gives `t = Im(z/ω₁) / Im(ω₂/ω₁)`. -/
noncomputable def tc (z : ℂ) : ℝ := (z / ω₁).im / (ω₂ / ω₁).im

/-- First lattice coordinate. -/
noncomputable def sc (z : ℂ) : ℝ := (z / ω₁).re - tc ω₁ ω₂ z * (ω₂ / ω₁).re

variable {ω₁ ω₂}

/-- Reduction modulo the lattice into the half-open fundamental parallelogram. -/
noncomputable def red (ω₁ ω₂ : ℂ) (z : ℂ) : ℂ :=
  z - (⌊sc ω₁ ω₂ z⌋ : ℂ) * ω₁ - (⌊tc ω₁ ω₂ z⌋ : ℂ) * ω₂

theorem decomp (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (z : ℂ) :
    z = (sc ω₁ ω₂ z : ℂ) * ω₁ + (tc ω₁ ω₂ z : ℂ) * ω₂ := by
  have key : z / ω₁ = (sc ω₁ ω₂ z : ℂ) + (tc ω₁ ω₂ z : ℂ) * (ω₂ / ω₁) := by
    apply Complex.ext
    · simp only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, sc]
      ring
    · simp only [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, tc, zero_add]
      exact (div_mul_cancel₀ _ him).symm
  calc z = (z / ω₁) * ω₁ := (div_mul_cancel₀ z hω).symm
    _ = (sc ω₁ ω₂ z : ℂ) * ω₁ + (tc ω₁ ω₂ z : ℂ) * ((ω₂ / ω₁) * ω₁) := by rw [key]; ring
    _ = _ := by rw [div_mul_cancel₀ ω₂ hω]

theorem tc_lin (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (s t : ℝ) :
    tc ω₁ ω₂ ((s : ℂ) * ω₁ + (t : ℂ) * ω₂) = t := by
  have : ((s : ℂ) * ω₁ + (t : ℂ) * ω₂) / ω₁ = s + t * (ω₂ / ω₁) := by
    rw [add_div, mul_div_assoc, div_self hω, mul_one, mul_div_assoc]
  simp only [tc, this, Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, zero_add]
  exact mul_div_cancel_right₀ t him

theorem sc_lin (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (s t : ℝ) :
    sc ω₁ ω₂ ((s : ℂ) * ω₁ + (t : ℂ) * ω₂) = s := by
  have : ((s : ℂ) * ω₁ + (t : ℂ) * ω₂) / ω₁ = s + t * (ω₂ / ω₁) := by
    rw [add_div, mul_div_assoc, div_self hω, mul_one, mul_div_assoc]
  rw [sc, tc_lin hω him, this]
  simp only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul]
  ring

theorem red_eq (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (z : ℂ) :
    red ω₁ ω₂ z = ((Int.fract (sc ω₁ ω₂ z) : ℝ) : ℂ) * ω₁
      + ((Int.fract (tc ω₁ ω₂ z) : ℝ) : ℂ) * ω₂ := by
  unfold red
  conv_lhs => arg 1; arg 1; rw [decomp hω him z]
  simp only [Int.fract, Complex.ofReal_sub, Complex.ofReal_intCast]
  ring

theorem red_add (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (z : ℂ) (m n : ℤ) :
    red ω₁ ω₂ (z + (m : ℂ) * ω₁ + (n : ℂ) * ω₂) = red ω₁ ω₂ z := by
  have hz : z + (m : ℂ) * ω₁ + (n : ℂ) * ω₂
      = (((sc ω₁ ω₂ z + m : ℝ)) : ℂ) * ω₁ + ((tc ω₁ ω₂ z + n : ℝ) : ℂ) * ω₂ := by
    conv_lhs => rw [decomp hω him z]
    push_cast; ring
  rw [red_eq hω him, red_eq hω him, hz, sc_lin hω him, tc_lin hω him,
    Int.fract_add_intCast, Int.fract_add_intCast]

end Coords

theorem zpow_eq_zero_of_bounds {P ρ x y : ℝ} (hP : 1 < P) (hρ : 0 < ρ) {k : ℤ}
    (h : x = y * P ^ k) (hx1 : ρ < x) (hx2 : x < P * ρ) (hy1 : ρ < y) (hy2 : y < P * ρ) :
    k = 0 := by
  have hP0 : 0 < P := by linarith
  have hy0 : 0 < y := by linarith
  by_contra hk
  rcases lt_or_gt_of_ne hk with hk | hk
  · have h1 : P ^ k ≤ P ^ (-1 : ℤ) := zpow_le_zpow_right₀ hP.le (by omega)
    have h2 : x ≤ y * P⁻¹ := by
      rw [h, ← zpow_neg_one]; exact mul_le_mul_of_nonneg_left h1 hy0.le
    have h3 : y * P⁻¹ < ρ := by rw [← div_eq_mul_inv, div_lt_iff₀ hP0]; linarith
    linarith
  · have h1 : P ^ (1 : ℤ) ≤ P ^ k := zpow_le_zpow_right₀ hP.le (by omega)
    rw [zpow_one] at h1
    have h2 : y * P ≤ x := by rw [h]; exact mul_le_mul_of_nonneg_left h1 hy0.le
    nlinarith

theorem exists_zpow_window {x ρ P : ℝ} (hx : 0 < x) (hρ : 0 < ρ) (hP : 1 < P) :
    ∃ k : ℤ, ρ < x * P ^ (-k) ∧ x * P ^ (-k) ≤ P * ρ := by
  obtain ⟨k, hk1, hk2⟩ := exists_mem_Ioc_zpow (div_pos hx hρ) hP
  have hP0 : 0 < P := by linarith
  have hpk : 0 < P ^ k := zpow_pos hP0 k
  refine ⟨k, ?_, ?_⟩
  · rw [zpow_neg, ← div_eq_mul_inv, lt_div_iff₀ hpk]
    rw [lt_div_iff₀ hρ] at hk1; linarith
  · rw [zpow_neg, ← div_eq_mul_inv, div_le_iff₀ hpk]
    rw [div_le_iff₀ hρ, zpow_add_one₀ hP0.ne'] at hk2; linarith

end LiouvilleThird
