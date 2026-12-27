/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Bar parity of the 9-strand release does not select the `2 sinh(τ/2)` scale

Bean `qou-c8oh`. The class `QOU.Nuclear.NineStrandConditionalDischarge.WeylBalancedFiniteQDilogScale`
carries its own conclusion `Λ = 8·G_q^sinh·m_e` as its only field. The bean asks for the premise
behind it: that the release across the decay saddle is bar-odd (`q ↦ q⁻¹` antisymmetric), and
that this premise selects the `2 sinh(τ/2) = s − s⁻¹` normaliser (`s² = q`).

This file states what the premise does and does not give. Scope (a) throughout.

## What is proved (no `sorry`, no new axiom)

* `release_barOdd_iff_scale_barEven`: for any logarithm `L` on units and a regular `L q`, the
  release `2·Λ·L(q)` of `QOU.Nuclear.NineStrandBetaAmplitude.nine_strand_release` is bar-odd
  **iff** the KMS scale is bar-invariant, `Λ(q⁻¹) = Λ(q)`. So the premise carries no content
  beyond a statement about `Λ`; it cannot be derived from the release formula.
* `twoSinhHalf_barOdd`, `fullSinh_barOdd`, `unitLog_barOdd`: `s − s⁻¹`, `s² − s⁻²` and
  `ln q` (any unit logarithm) are all bar-odd.
* `scale_barEven_of_barOdd_normaliser`: with a bar-odd mode sum `Σ`, **every** bar-odd
  normaliser `N` gives a bar-even scale `8·N·Σ·m_e`, hence a bar-odd release. Bar parity
  therefore does not choose among them.
* `fullSinh_sub_two_twoSinhHalf`: the two bar-odd normalisers `sinh τ = (s² − s⁻²)/2` and
  `2 sinh(τ/2) = s − s⁻¹` agree to first order at `s = 1` and differ for `s > 1`, by
  `(s − s⁻¹)(s − 1)²/s`.
* `monomial_barOdd_iff`: inside the one-parameter family `s^k·(s − s⁻¹)`, `k ∈ ℤ`, only
  `k = 0` is bar-odd (`q − 1 = s(s − s⁻¹)` and `1 − q⁻¹ = s⁻¹(s − s⁻¹)` are not).
* `WeylBalancedHermitianScale`, `scale_eq_of_hermitian`: the restated carrier. Its fields are
  the Hermitian premise (`Λ` bar-invariant) and the monomial form; the scale
  `Λ = 8·(s − s⁻¹)·Σ·m_e` is derived, not assumed. The monomial form is the load-bearing,
  underived restriction: `sinh τ` is bar-odd and lies outside it.

## What is not proved

That the 9-strand KMS scale `Λ` is bar-invariant, and that its normaliser is a monomial times
`s − s⁻¹`. Neither follows from the corpus. Measured 2026-11-15
(`docs/audits/2026-11-15-one-sided-weak-vertex.md` §4), no `Q_β` functional on record has a
definite bar parity.
-/

namespace QOU.Nuclear.WeylBalancedReleaseParity

/-! ## §1 The release is bar-odd iff the scale is bar-even -/

section Release

variable {R K : Type*} [CommRing R] [CommRing K]

/-- A unit logarithm is bar-odd: `L(q⁻¹) = −L(q)`. -/
theorem unitLog_inv (L : Rˣ → K) (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) (q : Rˣ) :
    L q⁻¹ = -L q := by
  have h1 : L 1 = 0 := by
    have h := hL 1 1
    rw [mul_one] at h
    linear_combination -h
  have h := hL q q⁻¹
  rw [mul_inv_cancel, h1] at h
  linear_combination -h

/-- **The premise is a statement about `Λ` alone.** Write the release at `q` as `2·Λ·L(q)` and at
`q⁻¹` as `2·Λ̄·L(q⁻¹)`, with `Λ̄ = Λ(q⁻¹)`. If `2·L(q)` is not a zero divisor, the release is
bar-odd iff `Λ̄ = Λ`. -/
theorem release_barOdd_iff_scale_barEven (L : Rˣ → K)
    (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) (q : Rˣ) (Λ Λbar : K)
    (hreg : ∀ c : K, c * (2 * L q) = 0 → c = 0) :
    2 * Λbar * L q⁻¹ = -(2 * Λ * L q) ↔ Λbar = Λ := by
  rw [unitLog_inv L hL q]
  constructor
  · intro h
    have h0 : (Λbar - Λ) * (2 * L q) = 0 := by linear_combination -h
    exact sub_eq_zero.mp (hreg _ h0)
  · rintro rfl
    ring

end Release

/-! ## §2 Bar-odd normalisers: there are many -/

section Normalisers

variable {R : Type*} [CommRing R]

/-- A function of `s ∈ Rˣ` is bar-odd if `f(s⁻¹) = −f(s)`. -/
def BarOdd (f : Rˣ → R) : Prop := ∀ s : Rˣ, f s⁻¹ = -f s

/-- A function of `s ∈ Rˣ` is bar-even if `f(s⁻¹) = f(s)`. -/
def BarEven (f : Rˣ → R) : Prop := ∀ s : Rˣ, f s⁻¹ = f s

/-- `2 sinh(τ/2) = s − s⁻¹`, with `s² = q`. -/
def twoSinhHalf (s : Rˣ) : R := (s : R) - ((s⁻¹ : Rˣ) : R)

/-- `2 sinh τ = s² − s⁻² = q − q⁻¹`. -/
def fullSinh (s : Rˣ) : R := (s : R) ^ 2 - ((s⁻¹ : Rˣ) : R) ^ 2

theorem twoSinhHalf_barOdd : BarOdd (twoSinhHalf (R := R)) := by
  intro s
  simp only [twoSinhHalf, inv_inv]
  ring

theorem fullSinh_barOdd : BarOdd (fullSinh (R := R)) := by
  intro s
  simp only [fullSinh, inv_inv]
  ring

/-- Every unit logarithm `L` (in particular `τ = ln q`) is a bar-odd normaliser. -/
theorem unitLog_barOdd (L : Rˣ → R) (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) : BarOdd L :=
  fun s => unitLog_inv L hL s

/-- A product of two bar-odd functions is bar-even. -/
theorem barEven_mul_of_barOdd {f g : Rˣ → R} (hf : BarOdd f) (hg : BarOdd g) :
    BarEven (fun s => f s * g s) := by
  intro s
  show f s⁻¹ * g s⁻¹ = f s * g s
  rw [hf s, hg s]
  ring

/-- **No selection by parity.** For a bar-odd mode sum `Σ` (proved termwise for the Weyl modes in
`weyl_balanced_gq_sinh_bar_even_commRing`), **every** bar-odd normaliser `N` gives a bar-even
scale `8·N·Σ·m_e`. -/
theorem scale_barEven_of_barOdd_normaliser (N Sig : Rˣ → R) (me : R) (hN : BarOdd N)
    (hS : BarOdd Sig) : BarEven (fun s => 8 * N s * Sig s * me) := by
  intro s
  show 8 * N s⁻¹ * Sig s⁻¹ * me = 8 * N s * Sig s * me
  rw [hN s, hS s]
  ring

/-- The three candidate normalisers `s − s⁻¹`, `s² − s⁻²`, `ln q` are all bar-odd, so all three
give a bar-odd release. -/
theorem three_barOdd_normalisers (L : Rˣ → R) (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) :
    BarOdd (twoSinhHalf (R := R)) ∧ BarOdd (fullSinh (R := R)) ∧ BarOdd L :=
  ⟨twoSinhHalf_barOdd, fullSinh_barOdd, unitLog_barOdd L hL⟩

/-- `sinh τ` and `2 sinh(τ/2)` differ by `(s − s⁻¹)(s − 1)²·s⁻¹`: in `τ`-normalisation,
`2·sinh τ − 2·(2 sinh(τ/2)) = (s − s⁻¹)(s − 1)²/s`. -/
theorem fullSinh_sub_two_twoSinhHalf (s : Rˣ) :
    fullSinh s - 2 * twoSinhHalf s =
      twoSinhHalf s * ((s : R) - 1) ^ 2 * ((s⁻¹ : Rˣ) : R) := by
  have h : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  unfold fullSinh twoSinhHalf
  linear_combination
    (-(s : R) ^ 2 + 2 * (s : R) + (s : R) * ((s⁻¹ : Rˣ) : R) - 2 * ((s⁻¹ : Rˣ) : R)) * h

end Normalisers

/-! ## §3 Ordered field: the monomial family, and distinctness at `s > 1` -/

section Ordered

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

theorem sub_inv_ne_zero_of_one_lt {s : F} (hs : 1 < s) : s - s⁻¹ ≠ 0 := by
  have hinv : s⁻¹ < 1 := inv_lt_one_of_one_lt₀ hs
  intro h
  linarith

/-- **Only `k = 0` is bar-odd in the family `s^k·(s − s⁻¹)`.** -/
theorem monomial_barOdd_iff (s : F) (hs : 1 < s) (k : ℤ) :
    s⁻¹ ^ k * (s⁻¹ - s) = -(s ^ k * (s - s⁻¹)) ↔ k = 0 := by
  have hne := sub_inv_ne_zero_of_one_lt hs
  have hpos : 0 < s := by linarith
  constructor
  · intro h
    have h1 : (s⁻¹ ^ k - s ^ k) * (s - s⁻¹) = 0 := by linear_combination -h
    have h2 : s⁻¹ ^ k = s ^ k := sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_right hne)
    rw [inv_zpow'] at h2
    have h3 : -k = k := zpow_right_injective₀ hpos (ne_of_gt hs) h2
    linarith
  · rintro rfl
    simp only [zpow_zero, one_mul]
    ring

/-- For `s > 1`, `sinh τ ≠ 2 sinh(τ/2)` (in the common normalisation `2 sinh τ` vs
`2·(s − s⁻¹)`): the two bar-odd normalisers are different numbers. -/
theorem fullSinh_ne_two_twoSinhHalf (s : F) (hs : 1 < s) :
    s ^ 2 - s⁻¹ ^ 2 ≠ 2 * (s - s⁻¹) := by
  have hne := sub_inv_ne_zero_of_one_lt hs
  have hpos : 0 < s := by linarith
  intro h
  have hid : s ^ 2 - s⁻¹ ^ 2 - 2 * (s - s⁻¹) = (s - s⁻¹) * (s - 1) ^ 2 * s⁻¹ := by
    linear_combination (-(s - s⁻¹) * (s - 2)) * mul_inv_cancel₀ hpos.ne'
  have h0 : (s - s⁻¹) * (s - 1) ^ 2 * s⁻¹ = 0 := by rw [← hid, h]; ring
  have hs1 : (s - 1) ^ 2 ≠ 0 := pow_ne_zero 2 (by linarith)
  have hsi : s⁻¹ ≠ 0 := inv_ne_zero (ne_of_gt hpos)
  exact mul_ne_zero (mul_ne_zero hne hs1) hsi h0

end Ordered

/-! ## §4 The restated carrier: premise as field, scale as theorem (§3b-cond item 5) -/

section Carrier

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **Restated `WeylBalancedFiniteQDilogScale`.** The fields are hypotheses, not the conclusion:
* `hermitian`: the KMS scale is bar-invariant (equivalently, by
  `release_barOdd_iff_scale_barEven`, the release is bar-odd);
* `monomial_form`: the normaliser is `s^k·(s − s⁻¹)` for some `k ∈ ℤ`.
Neither is derived in the corpus. `monomial_form` is the restriction that does the selecting:
`sinh τ` is bar-odd and is not of this form. -/
class WeylBalancedHermitianScale (Λ Sig : F → F) (me : F) : Prop where
  hermitian : ∀ s : F, 0 < s → Λ s⁻¹ = Λ s
  monomial_form : ∃ k : ℤ, ∀ s : F, 0 < s → Λ s = 8 * (s ^ k * (s - s⁻¹)) * Sig s * me

/-- **Scale derived from the carrier.** With a bar-odd, non-vanishing mode sum and `m_e ≠ 0`,
the carrier forces `k = 0`, i.e. `Λ = 8·(s − s⁻¹)·Σ·m_e = 8·G_q^sinh·m_e`. -/
theorem scale_eq_of_hermitian (Λ Sig : F → F) (me : F) [hC : WeylBalancedHermitianScale Λ Sig me]
    (hS : ∀ s : F, 0 < s → Sig s⁻¹ = -Sig s) (s : F) (hs : 1 < s) (hSne : Sig s ≠ 0)
    (hme : me ≠ 0) : Λ s = 8 * (s - s⁻¹) * Sig s * me := by
  obtain ⟨k, hk⟩ := hC.monomial_form
  have hpos : 0 < s := by linarith
  have hipos : 0 < s⁻¹ := inv_pos.mpr hpos
  have hbar := hC.hermitian s hpos
  rw [hk s⁻¹ hipos, hk s hpos, hS s hpos, inv_inv] at hbar
  have hodd : s⁻¹ ^ k * (s⁻¹ - s) = -(s ^ k * (s - s⁻¹)) := by
    have h8 : (8 : F) ≠ 0 := by norm_num
    have hc : (8 * Sig s * me) * (s⁻¹ ^ k * (s⁻¹ - s) + s ^ k * (s - s⁻¹)) = 0 := by
      linear_combination -hbar
    have hfac : 8 * Sig s * me ≠ 0 := mul_ne_zero (mul_ne_zero h8 hSne) hme
    have := (mul_eq_zero.mp hc).resolve_left hfac
    linear_combination this
  have hk0 : k = 0 := (monomial_barOdd_iff s hs k).mp hodd
  rw [hk s hpos, hk0, zpow_zero, one_mul]

end Carrier

end QOU.Nuclear.WeylBalancedReleaseParity
