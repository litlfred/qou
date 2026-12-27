/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.LaurentEval

/-!
# The phases of the surgery formula

The series `e^{2 a h}` and the root of unity `ζ ^ a`, for a `p`-integral number `a`, are
congruent to the same truncated power `pw a` of `1 + x`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison

variable {p : ℕ} [hp : Fact p.Prime]

theorem toS_sum {κ : Type*} (s : Finset κ) (f : κ → Polynomial (ratAt p)) :
    toS (∑ i ∈ s, f i) = ∑ i ∈ s, toS (f i) := by
  simp only [toS, Polynomial.map_sum]
  exact map_sum (Polynomial.coeToPowerSeries.ringHom) _ _

theorem toS_pow (f : Polynomial (ratAt p)) (n : ℕ) : toS (f ^ n) = toS f ^ n := by
  simp [toS]

theorem toS_C (r : ratAt p) : toS (Polynomial.C r) = C (r : ℚ) := by
  rw [toS, Polynomial.map_C, Polynomial.coe_C]; rfl

/-- The truncated power `(1 + x) ^ a` agrees with `e^{2 a h}` up to degree `p`. -/
theorem X_pow_dvd_phase (a : ratAt p) :
    X ^ p ∣ toX (rescale (2 * (a : ℚ)) (exp ℚ)) - toS (pw a) := by
  have e1 : toX (rescale (2 * (a : ℚ)) (exp ℚ)) =
      QuantumDilog.ev lnS (rescale (a : ℚ) (exp ℚ)) := by
    rw [toX, ev_rescale, ev_rescale, halfLog, lnS_eq, ← mul_assoc, ← map_mul]
    congr 3; ring
  have hX : ∀ m < 1, coeff m lnS = 0 := fun m hm => by
    rw [lnS_eq]; exact QuantumDilog.ord_logOneAdd ℚ m hm
  have h1 : X ^ p ∣ QuantumDilog.ev lnS (rescale (a : ℚ) (exp ℚ)) -
      ∑ l ∈ range p, C ((a : ℚ) ^ l * ((l.factorial : ℕ) : ℚ)⁻¹) * lnS ^ l := by
    rw [X_pow_dvd_iff]
    intro n hn
    rw [map_sub, QuantumDilog.coeff_ev hX _ hn, sub_eq_zero]
    refine congrArg _ (sum_congr rfl fun l _ => ?_)
    rw [coeff_rescale, coeff_exp, smul_eq_C_mul]
    simp
  have h2 : X ^ p ∣ (∑ l ∈ range p, C ((a : ℚ) ^ l * ((l.factorial : ℕ) : ℚ)⁻¹) * lnS ^ l) -
      toS (pw a) := by
    rw [pw, toS_sum, ← sum_sub_distrib]
    refine dvd_sum fun l hl => ?_
    rw [toS_mul, toS_C, toS_pow]
    push_cast
    rw [coe_invF (mem_range.1 hl), ← mul_sub]
    exact ((X_pow_dvd_lnS_sub (p := p)).trans (sub_dvd_pow_sub_pow _ _ l)).mul_left _
  rw [e1]
  convert dvd_add h1 h2 using 1
  ring

variable {E : Type*} [CommRing E] [Algebra ℚ E] [Algebra ℚ⟦X⟧ E] [IsScalarTower ℚ ℚ⟦X⟧ E]

/-- The phase, on the formal side. -/
theorem near_phase_formal {n : ℕ} (hn : n ≤ p) (a : ratAt p) :
    Near (psr E) (xE E) n (pw a) (algebraMap ℚ⟦X⟧ E (toX (rescale (2 * (a : ℚ)) (exp ℚ)))) := by
  rw [near_iff, ← algebraMap_toS, ← map_sub]
  exact algebraMap_mem_mult ((pow_dvd_pow _ hn).trans (X_pow_dvd_phase a))

variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

theorem map_pw (a b : ratAt p) (h : red p a = red p b) :
    (pw a).map (red p) = (pw b).map (red p) := by
  rw [pw, pw, Polynomial.map_sum, Polynomial.map_sum]
  refine sum_congr rfl fun l _ => ?_
  simp only [Polynomial.map_mul, Polynomial.map_C, map_mul, map_pow, Polynomial.map_pow, h]

/-- The phase, on the arithmetic side. -/
theorem near_phase_arith {n : ℕ} (hn : n ≤ p - 1) (a : ratAt p) :
    Near (disk p (ζ - 1)) (ζ - 1) n (pw a) (chr hζ (red p a)) := by
  set m : ℤ := (red p a).valMinAbs with hm
  have hma : ((m : ℤ) : ZMod p) = red p a := ZMod.coe_valMinAbs _
  refine Near.congr hζ hn (map_pw ((m : ℤ) : ratAt p) a (by rw [map_intCast, hma])) ?_
  rw [near_iff, ← hma]
  have h1 := AddSubgroup.neg_mem _ (ev_pw_intCast hζ m)
  rw [neg_sub] at h1
  exact mult_mono (self_mem_disk _) (hn.trans (Nat.sub_le _ _)) h1

end BraidKnotOctonion.RozanskyOhtsuki
