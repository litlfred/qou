import QOU.StandardModel.ThetaQcdFramingCp

/-!
# Symmetric q-integers are bar-symmetric, for every `n`

Bean `qou-cds1`, tranche S1.  The load-bearing half of the S1 finding that the
bar-parity condition cannot select a Habiro generator.

The empirical observation (PR #6282) was that the parity filter admits `[2]_q`,
`[3]_q`, `[4]_q`, `[5]_q` — every symmetric q-integer tested.  The reason
(`computations/qbeta/qbeta_bar_fixed_field_is_q_of_two_probe.py`, 19/19) is that
`Fix(bar) = ℚ(s)` with `s = q + q⁻¹ = [2]_q`, and every `[n]_q` is the Chebyshev
polynomial `U_{n-1}(s)`, hence lies in that fixed field.

This file proves the consequence directly and for **all** `n`, without needing
the Chebyshev identity or any field theory: the numerator and denominator of
`[n]_q` are each bar-**anti**-symmetric, and their product with the inverse unit
denominator is therefore bar-symmetric.  The two minus signs cancel.

**Base ring (§7c).**  Generic `{R : Type*} [CommRing R] [BarInvolution R]` with
units `q d : Rˣ` witnessing `(d : R) = q − q⁻¹`.  No ordering, no `Real.sqrt`,
no archimedean construct, no numerical `q₀`.  Pre-archimedean throughout.
-/

namespace QOU.BraidKnot.QuantumIntBarSymmetric

open QOU.StandardModel.ThetaQCDFraming

variable {R : Type*} [CommRing R] [BarInvolution R]

/-- `bar 0 = 0`, from additivity alone. -/
theorem bar_zero' : BarInvolution.bar (0 : R) = 0 := by
  have h : BarInvolution.bar (0 : R)
      = BarInvolution.bar (0 : R) + BarInvolution.bar (0 : R) := by
    conv_lhs => rw [show (0 : R) = 0 + 0 by rw [add_zero]]
    rw [BarInvolution.bar_add]
  linear_combination -h

/-- `bar` is additive-inverse preserving. -/
theorem bar_neg' (x : R) : BarInvolution.bar (-x) = -BarInvolution.bar x := by
  have h : BarInvolution.bar x + BarInvolution.bar (-x) = 0 := by
    rw [← BarInvolution.bar_add, add_neg_cancel, bar_zero']
  linear_combination h

/-- `bar` commutes with subtraction. -/
theorem bar_sub' (x y : R) :
    BarInvolution.bar (x - y) = BarInvolution.bar x - BarInvolution.bar y := by
  rw [sub_eq_add_neg, BarInvolution.bar_add, bar_neg', ← sub_eq_add_neg]

/-- `bar` commutes with natural powers. -/
theorem bar_pow' (x : R) (n : ℕ) :
    BarInvolution.bar (x ^ n) = (BarInvolution.bar x) ^ n := by
  induction n with
  | zero => simp [BarInvolution.bar_one]
  | succ n ih => simp [pow_succ, BarInvolution.bar_mul, ih]

/-- `bar` induces a unit involution on `Rˣ`. -/
def barUnit (x : Rˣ) : Rˣ where
  val := BarInvolution.bar (x : R)
  inv := BarInvolution.bar (↑x⁻¹ : R)
  val_inv := by rw [← BarInvolution.bar_mul, x.mul_inv, BarInvolution.bar_one]
  inv_val := by rw [← BarInvolution.bar_mul, x.inv_mul, BarInvolution.bar_one]

/-- `bar` commutes with unit inversion. -/
theorem bar_inv' (x : Rˣ) :
    BarInvolution.bar (↑x⁻¹ : R) = (↑(barUnit x)⁻¹ : R) := rfl

/-- The bar action on the deformation unit is an involution on `q`:
    `bar q = q⁻¹` forces `bar q⁻¹ = q`. -/
theorem bar_inv_eq (q : Rˣ) (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R)) :
    BarInvolution.bar (↑q⁻¹ : R) = (q : R) := by
  have := BarInvolution.bar_involutive (q : R)
  rwa [hbarq] at this

/-- The **symmetric** q-integer `[n]_q = (qⁿ - q⁻ⁿ)·d⁻¹` for units `q d : Rˣ`
    with `(d : R) = q - q⁻¹`. -/
def quantumInt (n : ℕ) (q d : Rˣ) : R :=
  ((q : R) ^ n - (↑q⁻¹ : R) ^ n) * (↑d⁻¹ : R)

/-- The numerator `qⁿ - q⁻ⁿ` is bar-**anti**-symmetric, for every `n`. -/
theorem numerator_bar_antisymmetric (q : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R)) (n : ℕ) :
    BarInvolution.bar ((q : R) ^ n - (↑q⁻¹ : R) ^ n) = -((q : R) ^ n - (↑q⁻¹ : R) ^ n) := by
  rw [bar_sub', bar_pow', bar_pow', hbarq, bar_inv_eq q hbarq, neg_sub]

/-- The denominator `q - q⁻¹` is bar-**anti**-symmetric. -/
theorem denominator_bar_antisymmetric (q : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R)) :
    BarInvolution.bar ((q : R) - (↑q⁻¹ : R)) = -((q : R) - (↑q⁻¹ : R)) := by
  rw [bar_sub', hbarq, bar_inv_eq q hbarq, neg_sub]

/-- The inverse unit denominator `d⁻¹` is also bar-**anti**-symmetric. -/
theorem denominator_inv_bar_antisymmetric (q d : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R))
    (hd : (d : R) = (q : R) - (↑q⁻¹ : R)) :
    BarInvolution.bar (↑d⁻¹ : R) = -(↑d⁻¹ : R) := by
  have hbd : BarInvolution.bar (d : R) = -(d : R) := by
    rw [hd, denominator_bar_antisymmetric q hbarq]
  have h1 : (-(d : R)) * BarInvolution.bar (↑d⁻¹ : R) = 1 := by
    rw [← hbd, ← BarInvolution.bar_mul, d.mul_inv, BarInvolution.bar_one]
  have h2 : (d : R) * (-BarInvolution.bar (↑d⁻¹ : R)) = 1 := by
    linear_combination h1
  have h3 : -BarInvolution.bar (↑d⁻¹ : R) = (↑d⁻¹ : R) :=
    Units.eq_inv_of_mul_eq_one_left h2
  linear_combination -h3

/-- **Every symmetric q-integer is bar-symmetric.**

    Both numerator and inverse denominator are bar-anti-symmetric; the two signs
    cancel in the product.  Holds for all `n : ℕ` over any `[CommRing R]`. -/
theorem quantumInt_isCPEven (q d : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R))
    (hd : (d : R) = (q : R) - (↑q⁻¹ : R)) (n : ℕ) :
    IsCPEven (quantumInt n q d) := by
  unfold IsCPEven quantumInt
  rw [BarInvolution.bar_mul, numerator_bar_antisymmetric q hbarq n,
      denominator_inv_bar_antisymmetric q d hbarq hd, neg_mul_neg]

/-- Restated as the parity statement the S1 argument uses: the bar-parity gate
    admits `[n]_q` for **every** `n`, so it cannot distinguish between them. -/
theorem parity_gate_admits_all_quantumInt (q d : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R))
    (hd : (d : R) = (q : R) - (↑q⁻¹ : R)) :
    ∀ n : ℕ, IsCPEven (quantumInt n q d) :=
  fun n => quantumInt_isCPEven q d hbarq hd n

/-- Adding the bar-involution image of the denominator to the denominator itself yields zero. -/
theorem denominator_bar_add_self_eq_zero (q : Rˣ)
    (hbarq : BarInvolution.bar (q : R) = (↑q⁻¹ : R)) :
    BarInvolution.bar ((q : R) - (↑q⁻¹ : R)) + ((q : R) - (↑q⁻¹ : R)) = 0 := by
  rw [denominator_bar_antisymmetric q hbarq, neg_add_cancel]

end QOU.BraidKnot.QuantumIntBarSymmetric
