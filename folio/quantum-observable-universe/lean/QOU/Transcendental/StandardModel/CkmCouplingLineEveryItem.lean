import QOU.StandardModel.CkmCouplingLineTraces
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The positivity bit marks one coupling line

One theorem for the page `appendix-standard-model/ckm-coupling-line-positivity-bit`. The algebra is in
`QOU/StandardModel/CkmCouplingLineTraces.lean`. The analytic part is the value of the traces at
`ζ = exp (2 π i / 5)`: the first trace is `2 cos (2 π / 5) = φ - 1 = 1 / φ` with `φ = 2 cos (π / 5)`, and
it is positive.

Archimedean step: T1 ckm_positivity_bit_every_item
-/

set_option autoImplicit false

open Complex

namespace QOU.Transcendental.StandardModel.CkmCouplingLine

open QOU.StandardModel.CkmCouplingLinePositivity

/-- **The positivity bit marks one coupling line.**

1. For a root `ζ` of `1 + x + x² + x³ + x⁴` in a ring that contains an ordered ring `K` with the two
   traces `a, b`: `a + b = -1`, `a b = -1`, and exactly one of them is positive. A ring map with
   `ζ ↦ ζ²` exchanges them. With `φ = 1 + a` one has `φ² = φ + 1`, `a φ = 1`, and `a > 0` exactly when
   `φ > 0`.
2. The power `c^t` acts on the line of charge `e` by `ζ^(t e)`. The labelled strands determine `t`, and
   with the class of the exponent and its sign they mark exactly one line; the other counts of the page
   are in the same clause.
3. For `ζ = exp (2 π i / 5)` the traces are real, `ζ + ζ⁴ = 2 cos (2 π / 5) = φ - 1 = 1 / φ` with
   `φ = 2 cos (π / 5)`, and this trace is positive while the other is not. So the marked line for the
   positive sign is the one with `t e = 1`, on which `c^t` acts by `ζ`, and for the negative sign it acts
   by `ζ⁻¹`; the imaginary part of `ζ` is positive and that of `ζ⁻¹` is negative. -/
theorem ckm_positivity_bit_every_item :
    (∀ {K S : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing S] (i : K →+* S),
      Function.Injective i → ∀ ζ : S, ζ ^ 5 = 1 → 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 →
      ∀ a b : K, i a = ζ + ζ ^ 4 → i b = ζ ^ 2 + ζ ^ 3 →
      (a + b = -1 ∧ a * b = -1) ∧ ((0 < a ∧ ¬ 0 < b) ∨ (0 < b ∧ ¬ 0 < a)) ∧
        ((1 + a) ^ 2 = (1 + a) + 1 ∧ a * (1 + a) = 1 ∧ (0 < a ↔ 0 < 1 + a))) ∧
    (∀ {S : Type} [CommRing S] (ζ : S), ζ ^ 5 = 1 →
      (∀ σ : S →+* S, σ ζ = ζ ^ 2 →
        σ (ζ + ζ ^ 4) = ζ ^ 2 + ζ ^ 3 ∧ σ (ζ ^ 2 + ζ ^ 3) = ζ + ζ ^ 4) ∧
      ∀ t e : ZMod 5, (ζ ^ e.val) ^ t.val = ζ ^ (t * e).val) ∧
    ((∀ u d : ZMod 5, u ≠ d → ∃ t : ZMod 5, (t ≠ 0 ∧ u + t = d) ∧ ∀ t', u + t' = d → t' = t) ∧
    (∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      ∃ e : ZMod 5, (e ≠ 0 ∧ t * e = o * p) ∧ (∀ e', t * e' = o * p → e' = e) ∧
        (∀ e', -t * e' = -o * p ↔ e' = e) ∧ (∀ e', -t * e' = o * p ↔ e' = -e) ∧
        (∀ e', t * e' = -o * p ↔ e' = -e) ∧ -e ≠ e) ∧
    (∀ t o : ZMod 5, t ≠ 0 → (o = 1 ∨ o = -1) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = o * 1 ∨ t * e = o * 2).card = 2) ∧
    (∀ t p : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = 1 * p ∨ t * e = -1 * p).card = 2) ∧
    (∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = o * p ∨ -t * e = o * p).card = 2) ∧
    (∀ t j e : ZMod 5, t ≠ 0 → j ≠ 0 → t * e = j → ∀ e', t * e' = 2 * j → e' ≠ e) ∧
    ∀ t j : ZMod 5, t ≠ 0 → j ≠ 0 → ∀ e : ZMod 5, e ≠ 0 →
      t * e = j ∨ t * e = 2 * j ∨ t * e = 4 * j ∨ t * e = 3 * j) ∧
    ∃ ζ : ℂ, ζ = exp (2 * Real.pi * I / 5) ∧ ζ ^ 5 = 1 ∧ 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 ∧
      ((2 * Real.cos (2 * Real.pi / 5) : ℝ) : ℂ) = ζ + ζ ^ 4 ∧
      ((-(2 * Real.cos (Real.pi / 5)) : ℝ) : ℂ) = ζ ^ 2 + ζ ^ 3 ∧
      0 < 2 * Real.cos (2 * Real.pi / 5) ∧ 0 < 2 * Real.cos (Real.pi / 5) ∧
      2 * Real.cos (2 * Real.pi / 5) = 2 * Real.cos (Real.pi / 5) - 1 ∧
      2 * Real.cos (2 * Real.pi / 5) = 1 / (2 * Real.cos (Real.pi / 5)) ∧
      (0 < ζ.im ∧ (ζ⁻¹).im < 0) ∧
      ∀ t e : ZMod 5, (t * e = 1 → (ζ ^ e.val) ^ t.val = ζ) ∧ (t * e = -1 → (ζ ^ e.val) ^ t.val = ζ⁻¹) := by
  refine ⟨fun i hi ζ h5 hs a b ha hb => traces_in_ordered_ring i hi ζ h5 hs a b ha hb,
    fun ζ h5 => ⟨trace_swap ζ h5, pow_charge ζ h5⟩, line_data, exp (2 * Real.pi * I / 5), rfl, ?_⟩
  have hp : IsPrimitiveRoot (exp (2 * Real.pi * I / 5)) 5 := by
    have := isPrimitiveRoot_exp 5 (by norm_num)
    exact_mod_cast this
  have h5 := hp.pow_eq_one
  have hs : 1 + exp (2 * Real.pi * I / 5) + exp (2 * Real.pi * I / 5) ^ 2 +
      exp (2 * Real.pi * I / 5) ^ 3 + exp (2 * Real.pi * I / 5) ^ 4 = 0 := by
    have := hp.geom_sum_eq_zero (by norm_num)
    simpa [Finset.sum_range_succ] using this
  have hpi := Real.pi_pos
  have ha : ((2 * Real.cos (2 * Real.pi / 5) : ℝ) : ℂ) =
      exp (2 * Real.pi * I / 5) + exp (2 * Real.pi * I / 5) ^ 4 := by
    push_cast
    rw [two_cos, ← exp_nat_mul]
    congr 1
    · congr 1; ring
    · rw [show ((4 : ℕ) : ℂ) * (2 * Real.pi * I / 5) = -(2 * Real.pi / 5) * I + 2 * Real.pi * I by
        push_cast; ring, exp_add, exp_two_pi_mul_I, mul_one]
  have hb : ((-(2 * Real.cos (Real.pi / 5)) : ℝ) : ℂ) =
      exp (2 * Real.pi * I / 5) ^ 2 + exp (2 * Real.pi * I / 5) ^ 3 := by
    rw [← mul_neg, ← Real.cos_pi_sub]
    push_cast
    rw [two_cos, ← exp_nat_mul, ← exp_nat_mul]
    congr 1
    · congr 1; push_cast; ring
    · rw [show ((3 : ℕ) : ℂ) * (2 * Real.pi * I / 5) =
        -(Real.pi - Real.pi / 5) * I + 2 * Real.pi * I by push_cast; ring, exp_add,
        exp_two_pi_mul_I, mul_one]
  obtain ⟨⟨h1, h2⟩, -, -⟩ := traces_in_ordered_ring ofRealHom ofReal_injective _ h5 hs _ _ ha hb
  have hpa : 0 < Real.cos (2 * Real.pi / 5) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hpb : 0 < Real.cos (Real.pi / 5) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsin : 0 < Real.sin (2 * Real.pi / 5) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hexp : exp (2 * Real.pi * I / 5) = exp (((2 * Real.pi / 5 : ℝ) : ℂ) * I) := by congr 1; push_cast; ring
  refine ⟨h5, hs, ha, hb, by linarith, by linarith, by linarith, ?_, ⟨?_, ?_⟩, fun t e => ⟨fun hte => ?_, fun hte => ?_⟩⟩
  · rw [eq_div_iff (by linarith)]
    linarith
  · rw [hexp, exp_ofReal_mul_I_im]; exact hsin
  · rw [hexp, ← exp_neg, ← neg_mul, ← ofReal_neg, exp_ofReal_mul_I_im, Real.sin_neg]; linarith
  · rw [pow_charge _ h5, hte]
    exact pow_one _
  · rw [pow_charge _ h5, hte]
    refine eq_inv_of_mul_eq_one_left ?_
    rw [← pow_succ]
    exact h5

end QOU.Transcendental.StandardModel.CkmCouplingLine
