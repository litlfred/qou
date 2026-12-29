import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The per-quark flavour split: what the pivot can and cannot give

Target: Step 2 of `prf:flavor-split-aether`
(`mass-theory/flavor-split-substrate-proof.md`), which sets

    (μ_d − μ_u) / μ_avg  ≈  h² · ħ_q · t⁻¹,      h = q − q⁻¹,  ħ_q = (q − 1)/q,

with `t` a unit and `t² = q`, as a fitted ansatz (selection against the target).
This file asks whether the corpus already derives that quantity. It does **not**;
the file records why, in three exact statements. No measured number appears.

Setting (all on main):

* Proton and neutron are the `I₃ = ±½` isospin weight spaces of `(ℂ²)^{⊗3}`, u = e₁
  (orientation forced, PR #7971).
* `NucleonIsospinExclusions.restrictedTrace_ratio`: for **every** braid word
  `w`, the quantum trace restricted to the weight spaces obeys
  `T_p(w) = q² · T_n(w)`. `commutant_restrictedTrace_ratio` extends this to the
  `U_q(sl₂)` commutant. So inside the Schur–Weyl class the only p/n
  differentiator is the pivot power `q²`.

## What is proved here

1. `perQuark_split_of_nucleon_ratio` — **inversion.** If the nucleon masses are
   additive over strands (`M_p = 2μ_u + μ_d`, `M_n = μ_u + 2μ_d`) and
   `M_p = ρ · M_n`, then `(μ_d − μ_u)/μ_avg = 6(1 − ρ)/(1 + ρ)` exactly.
   With the pivot ratio `ρ = q^{±2}` this is `∓6 (q² − 1)/(q² + 1)`.
2. `pivotSplit_bar_odd` — that split is **exactly** bar-odd, `g(q⁻¹) = −g(q)`.
   `ansatz_bar` — the ansatz is not: with `f` as in 3 and `t` a unit with `t² = q`,
   `f(t⁻¹) = −t⁴ f(t)`. This settles condition (a) of Step 2 in Lean.
3. `ansatz_ne_pivotSplit` — **no pivot power gives the ansatz.** For every
   `c ≠ 0` and every `m ≥ 1`, the rational functions `c (t^m − 1)/(t^m + 1)`
   and `f(t) = (t⁴ − 1)²(t² − 1)/t⁷` differ. Reason: the ansatz has a triple
   zero at `t = 1`, every pivot split a simple one. This covers ρ = q^{±k} for
   every `k ≥ 1` (m = 2k, c = ∓6), the per-strand K-weight reading (c = ±2), and
   any power-law mass map `M ∝ T^s` with `s ≠ 0` integer, where `T` is the restricted
   trace above (ρ = q^{2s}, since `T_p = q² T_n`).

## Scope

(b) for the class stated: additive strands, a nucleon ratio that is a nonzero
power of q. It says nothing about an object that breaks `U_q(sl₂)` symmetry;
the 2026-11-16 Bridge B audit records that the corpus contains none. The
Step-1 relation of the same proof is in the excised convention C and is not
touched here.
-/

namespace QOU.FlavorDressing.PivotSplitOrder

open Polynomial

/-! ## 1. Inverting the strand sum (over any commutative ring) -/

section RingForms

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

private theorem inverse_eq_of_mul_eq_one {a b : R} (hab : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b hab
  simpa using (Ring.inverse_mul_eq_iff_eq_mul a 1 b ha).mpr hab.symm

/-- From a nucleon ratio `M_p = ρ · M_n` and additive strands, the per-quark
split is `6(1 − ρ)/(1 + ρ)`; over any commutative ring, with `A` and `1 + ρ`
units (then `U + D` is a unit too, since `3 (U + D) = A (1 + ρ)`). -/
theorem perQuark_split_of_nucleon_ratioR
    (U D A ρ : R) (hp : 2 * U + D = ρ * A) (hn : U + 2 * D = A)
    (hA : IsUnit A) (hρ : IsUnit (1 + ρ)) :
    (D - U) * 2 * ri (U + D) = 6 * (1 - ρ) * ri (1 + ρ) := by
  have h3 : 3 * (U + D) = A * (1 + ρ) := by linear_combination hp + hn
  have hu : IsUnit (U + D) := isUnit_of_mul_isUnit_right (h3 ▸ hA.mul hρ)
  have eu := Ring.mul_inverse_cancel _ hu
  have er := Ring.mul_inverse_cancel _ hρ
  linear_combination 2 * ri (U + D) * (hn - hp) - 2 * A * (1 - ρ) * ri (U + D) * er
    + 6 * (1 - ρ) * ri (1 + ρ) * eu - 2 * (1 - ρ) * ri (U + D) * ri (1 + ρ) * (hp + hn)

/-- The pivot split `g(q) = 6(1 − q²)/(1 + q²)` (proton heavier by `q²`), with the
division read as `Ring.inverse`. -/
noncomputable def pivotSplit (q : R) : R :=
  6 * (1 - q ^ 2) * ri (1 + q ^ 2)

/-- Pivot ratio `ρ = q²` substituted into the inversion. -/
theorem perQuark_split_pivotR
    (U D A q : R) (hp : 2 * U + D = q ^ 2 * A) (hn : U + 2 * D = A)
    (hA : IsUnit A) (hq2 : IsUnit (1 + q ^ 2)) :
    (D - U) * 2 * ri (U + D) = pivotSplit q :=
  perQuark_split_of_nucleon_ratioR U D A (q ^ 2) hp hn hA hq2

/-! ## 2. Bar parity -/

/-- The pivot split is exactly bar-odd. -/
theorem pivotSplit_bar_oddR (q : R) (hq : IsUnit q) (hq2 : IsUnit (1 + q ^ 2)) :
    pivotSplit (ri q) = -pivotSplit q := by
  unfold pivotSplit
  have hinvq := Ring.mul_inverse_cancel q hq
  have hq2inv := Ring.mul_inverse_cancel _ hq2
  have hw : ri (1 + ri q ^ 2) = q ^ 2 * ri (1 + q ^ 2) :=
    inverse_eq_of_mul_eq_one
      (by linear_combination hq2inv + ri (1 + q ^ 2) * (q * ri q + 1) * hinvq)
  rw [hw]
  linear_combination (-6 * ri (1 + q ^ 2) * (q * ri q + 1)) * hinvq

/-- The Step-2 ansatz in `t`, a unit with `t² = q`: `h² ħ_q t⁻¹ = (t⁴ − 1)²(t² − 1)/t⁷`, with the
division read as `Ring.inverse`. -/
noncomputable def ansatz (t : R) : R :=
  (t ^ 4 - 1) ^ 2 * (t ^ 2 - 1) * ri (t ^ 7)

/-- The ansatz written from its factors: `h = (t⁴−1)/t²`, `ħ_q = (t²−1)/t²`. -/
theorem ansatz_eq_factorsR (t : R) :
    ansatz t = ((t ^ 4 - 1) * ri (t ^ 2)) ^ 2 * ((t ^ 2 - 1) * ri (t ^ 2)) * ri t := by
  unfold ansatz
  simp only [← Ring.inverse_pow]
  ring

/-- Condition (a) of Step 2 fails: the ansatz is bar-odd only up to `t⁴ = q²`. -/
theorem ansatz_barR (t : R) (ht : IsUnit t) :
    ansatz (ri t) = -(t ^ 4) * ansatz t := by
  unfold ansatz
  have hinvt := Ring.mul_inverse_cancel t ht
  have hinv : ri (ri t) = t := inverse_eq_of_mul_eq_one (Ring.inverse_mul_cancel t ht)
  simp only [← Ring.inverse_pow, hinv]
  linear_combination (t^4*(t^9*ri t^6 + t^8*ri t^5 - t^7*ri t^6 + t^7*ri t^4 - t^6*ri t^5
    + t^6*ri t^3 - 2*t^5*ri t^6 - t^5*ri t^4 + t^5*ri t^2 - 2*t^4*ri t^5 - t^4*ri t^3 + t^4*ri t
    + 2*t^3*ri t^6 - 2*t^3*ri t^4 - t^3*ri t^2 + t^3 + t^2*ri t^9 - t^2*ri t^7 + t*ri t^8
    + ri t^7)) * hinvt

end RingForms

/-! ### The same statements over a field -/

section FieldForms

variable {R : Type*} [Field R]

theorem pivotSplit_eq_div (q : R) : pivotSplit q = 6 * (1 - q ^ 2) / (1 + q ^ 2) := by
  rw [pivotSplit, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ansatz_eq_div (t : R) : ansatz t = (t ^ 4 - 1) ^ 2 * (t ^ 2 - 1) / t ^ 7 := by
  rw [ansatz, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- From a nucleon ratio `M_p = ρ · M_n` and additive strands, the per-quark
split is `6(1 − ρ)/(1 + ρ)`. -/
theorem perQuark_split_of_nucleon_ratio [CharZero R]
    (U D A ρ : R) (hp : 2 * U + D = ρ * A) (hn : U + 2 * D = A)
    (hA : A ≠ 0) (hρ : 1 + ρ ≠ 0) :
    (D - U) / ((U + D) / 2) = 6 * (1 - ρ) / (1 + ρ) := by
  have hsplit := perQuark_split_of_nucleon_ratioR U D A ρ hp hn hA.isUnit hρ.isUnit
  simp only [Ring.inverse_eq_inv'] at hsplit
  rw [div_div_eq_mul_div, div_eq_mul_inv, div_eq_mul_inv]
  exact hsplit

/-- Pivot ratio `ρ = q²` substituted into the inversion. -/
theorem perQuark_split_pivot [CharZero R]
    (U D A q : R) (hp : 2 * U + D = q ^ 2 * A) (hn : U + 2 * D = A)
    (hA : A ≠ 0) (hq2 : 1 + q ^ 2 ≠ 0) :
    (D - U) / ((U + D) / 2) = pivotSplit q :=
  (perQuark_split_of_nucleon_ratio U D A (q ^ 2) hp hn hA hq2).trans (pivotSplit_eq_div q).symm

/-- The pivot split is exactly bar-odd. -/
theorem pivotSplit_bar_odd (q : R) (hq : q ≠ 0)
    (hq2 : 1 + q ^ 2 ≠ 0) : pivotSplit q⁻¹ = -pivotSplit q := by
  simpa only [Ring.inverse_eq_inv'] using pivotSplit_bar_oddR q hq.isUnit hq2.isUnit

/-- The ansatz written from its factors: `h = (t⁴−1)/t²`, `ħ_q = (t²−1)/t²`. -/
theorem ansatz_eq_factors (t : R) (_ht : t ≠ 0) :
    ansatz t = ((t ^ 4 - 1) / t ^ 2) ^ 2 * ((t ^ 2 - 1) / t ^ 2) / t := by
  rw [ansatz_eq_factorsR]
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Condition (a) of Step 2 fails: the ansatz is bar-odd only up to `t⁴ = q²`. -/
theorem ansatz_bar (t : R) (ht : t ≠ 0) :
    ansatz t⁻¹ = -(t ^ 4) * ansatz t := by
  simpa only [Ring.inverse_eq_inv'] using ansatz_barR t ht.isUnit

end FieldForms

/-! ## 3. Order of vanishing at `t = 1` -/

/-- A double root at 1 kills the derivative at 1. -/
theorem derivative_eval_one_of_sq_dvd {p : ℚ[X]} (hdvd : (X - 1) ^ 2 ∣ p) :
    (derivative p).eval 1 = 0 := by
  obtain ⟨cof, rfl⟩ := hdvd
  simp [derivative_mul, derivative_pow]

/-- The ansatz numerator has `(t − 1)³` as a factor. -/
theorem ansatz_numerator_factor :
    ((X : ℚ[X]) ^ 4 - 1) ^ 2 * (X ^ 2 - 1) =
      (X - 1) ^ 3 * ((X ^ 3 + X ^ 2 + X + 1) ^ 2 * (X + 1)) := by
  ring

/-- **No pivot power reproduces the ansatz.** Cleared of denominators
(`t⁷ (t^m + 1)`, nonzero near `t = 1`), the identity
`c (t^m − 1)/(t^m + 1) = (t⁴ − 1)²(t² − 1)/t⁷` is false for every `c ≠ 0`,
`m ≥ 1`. -/
theorem ansatz_ne_pivotSplit (c : ℚ) (hc : c ≠ 0) (m : ℕ) (hm : 1 ≤ m) :
    C c * ((X : ℚ[X]) ^ m - 1) * X ^ 7 ≠
      ((X : ℚ[X]) ^ 4 - 1) ^ 2 * (X ^ 2 - 1) * (X ^ m + 1) := by
  intro heq
  have hdvd : (X - 1) ^ 2 ∣ C c * ((X : ℚ[X]) ^ m - 1) * X ^ 7 := by
    rw [heq, ansatz_numerator_factor]
    exact ⟨(X - 1) * ((X ^ 3 + X ^ 2 + X + 1) ^ 2 * (X + 1)) * (X ^ m + 1), by ring⟩
  have h0 := derivative_eval_one_of_sq_dvd hdvd
  simp [derivative_mul, derivative_X_pow, hc] at h0
  omega

end QOU.FlavorDressing.PivotSplitOrder
