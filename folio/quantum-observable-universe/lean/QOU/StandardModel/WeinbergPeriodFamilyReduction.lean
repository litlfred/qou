/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic

/-!
# Reduction of the Weinberg running-period candidates to one q-correction coefficient

Beans `qou-mr0u`, `qou-d69e`. Owner ruling 2026-12-10: keep the `sin²θ_W` row open, select none.

Three of the four corpus candidates for the scaled log-period `t = ln(M_U/M_Z)/(2π)` are
`t_G = 4` (Bring genus), `t_F = [2]_q²` (fibre-dressed genus) and `t_Q = [4]_q` (quantum genus).
Over any `[CommRing R]` with `q : Rˣ`, `s := q + q⁻¹` and `h := q - q⁻¹`, this file proves

* `s² = 4 + h²`, so `t_F = 4 + h²` exactly;
* `[4]_q = s³ - 2s = s (2 + h²)` and `[4]_q - 4 = (s - 2)(s² + 2 s + 4) - 0`-style factorisation
  `[4]_q - 4 = (s - 2) (s² + 2 s + 4) - ...` is replaced by the exact form
  `[4]_q - [2]_q² = s (s - 2) (s + 1)`;
* all three coincide with `4` at `q = 1` and are bar-even (`q ↔ q⁻¹` invariant);
* under the cleared one-loop Georgi-Quinn-Weinberg law `24 A x = 9 A - 109 t`, two candidates differ in
  `x` by the exact amount `24 A (x_G - x_F) = 109 h²`.

So, target-free, the three candidates are one classical period `4` with different `h²`-corrections;
the structure alone does not pick the correction. No measured value enters, and nothing here
selects a candidate. The fourth candidate (Sweedler 4-hop, `t_S = 4 ln (q² - 1)⁻¹ / (2π)`) is
transcendental and diverges as `q → 1`; that is recorded in the audit, not proved here.

-- Ref: [georgi-quinn-weinberg1974]
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeinbergPeriodFamilyReduction

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`. -/
def s (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- `h = q - q⁻¹`. -/
def h (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- `[4]_q = q³ + q + q⁻¹ + q⁻³`. -/
def q4 (q : Rˣ) : R :=
  (q : R) ^ 3 + (q : R) + ((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3

lemma mul_inv_val (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
  rw [← Units.val_mul]; simp

theorem s_sq (q : Rˣ) : (s q : R) ^ 2 = 4 + (h q : R) ^ 2 := by
  have := mul_inv_val (R := R) q
  unfold s h
  linear_combination 4 * this

/-- `[4]_q = s³ - 2 s`. -/
theorem q4_eq (q : Rˣ) : (q4 q : R) = (s q : R) ^ 3 - 2 * s q := by
  have := mul_inv_val (R := R) q
  unfold q4 s
  set a : R := (q : R)
  set b : R := ((q⁻¹ : Rˣ) : R)
  linear_combination (-3 * a - 3 * b) * this

/-- `[4]_q - [2]_q² = s (s - 2) (s + 1)`. -/
theorem q4_sub_s_sq (q : Rˣ) :
    (q4 q : R) - (s q) ^ 2 = s q * (s q - 2) * (s q + 1) := by
  rw [q4_eq]; ring

/-- The exact `h²` form: `[4]_q = s (2 + h²)`. -/
theorem q4_eq_s_mul (q : Rˣ) : (q4 q : R) = s q * (2 + (h q) ^ 2) := by
  rw [q4_eq]
  have := s_sq (R := R) q
  linear_combination (s q) * this

/-- At `q = 1` all three candidate periods equal the classical genus `4`. -/
theorem classical_limit : (s (1 : Rˣ) : R) ^ 2 = 4 ∧ (q4 (1 : Rˣ) : R) = 4 := by
  refine ⟨?_, ?_⟩ <;> simp [s, q4] <;> norm_num

/-- Bar parity: `q ↔ q⁻¹` fixes `s` and `h²`, hence every candidate. -/
theorem bar_even (q : Rˣ) :
    (s q⁻¹ : R) = s q ∧ (h q⁻¹ : R) ^ 2 = (h q) ^ 2 ∧ (q4 q⁻¹ : R) = q4 q := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [s, h, q4] <;> ring

/-- Exact shift of the cleared one-loop GQW `sin²` between the genus period and the fibre-dressed
period: `24 A (x_G - x_F) = 109 h²`. -/
theorem gqw_shift_genus_to_fibre (q : Rˣ) (A xG xF : R)
    (hG : 24 * A * xG = 9 * A - 109 * 4)
    (hF : 24 * A * xF = 9 * A - 109 * (s q) ^ 2) :
    24 * A * (xG - xF) = 109 * (h q) ^ 2 := by
  have := s_sq (R := R) q
  linear_combination hG - hF + 109 * this

/-- Same, genus to quantum genus: `24 A (x_G - x_Q) = 109 ([4]_q - 4)`. -/
theorem gqw_shift_genus_to_quantum (q : Rˣ) (A xG xQ : R)
    (hG : 24 * A * xG = 9 * A - 109 * 4)
    (hQ : 24 * A * xQ = 9 * A - 109 * (q4 q)) :
    24 * A * (xG - xQ) = 109 * ((q4 q) - 4) := by
  linear_combination hG - hQ

/-- **The boundary `α₁ = α₂` picks at most one scale.** At one loop `α₁⁻¹ - α₂⁻¹` is affine in the
scaled log `t` with slope `b₁ - b₂` (`= 109/15` in the minimal SM, never zero). So "the scale where
hypercharge and `SU(2)_L` come from one trace form" is well defined: two such `t` coincide. This is what
lets `sin²θ_W(M_U) = 3/8` be read as the definition of `M_U` (an identification) rather than as a
further premise; where `M_U` lies is then the whole content, carried by the period. -/
theorem boundary_crossing_unique {R : Type*} [CommRing R] [IsDomain R]
    (d0 b12 t t' : R) (hb : b12 ≠ 0)
    (ht : d0 + b12 * t = 0) (ht' : d0 + b12 * t' = 0) : t = t' := by
  have : b12 * (t - t') = 0 := by linear_combination ht - ht'
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hb
  · exact sub_eq_zero.mp h

section Ordered
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- If `s > 2` (i.e. `q ≠ 1` for `q > 0`), the candidates are strictly ordered `4 < [2]² < [4]`. -/
theorem strict_order (q : Kˣ) (hs : 2 < (s q : K)) :
    (4 : K) < (s q) ^ 2 ∧ (s q) ^ 2 < q4 q := by
  have h1 : (4 : K) < (s q) ^ 2 := by nlinarith
  refine ⟨h1, ?_⟩
  have h2 := q4_sub_s_sq (R := K) q
  have : 0 < s q * (s q - 2) * (s q + 1) := by
    have : 0 < s q := by linarith
    have : 0 < s q - 2 := by linarith
    have : 0 < s q + 1 := by linarith
    positivity
  linarith

/-- **`[2]_q²` is the q-dimension of no 4-dimensional `S₅`-module (prune of the fibre-dressed period).**
By the q-hook formula `dim_q λ = [5]_q! / ∏ [h_c]_q` (`computations/substrate/young_qdim.py`), the only
irreducible `S₅`-modules of classical dimension `≤ 4` are the trivial and sign modules (`dim_q = 1`) and
the hook Specht modules `S^(4,1)`, `S^(2,1,1,1)` (`dim_q = [4]_q`; exact check in
`computations/probes/weinberg_period_s5_qdim_probe.py`). So a 4-dimensional `S₅`-module has
q-dimension `4` or `[4]_q`. For `s > 2` neither equals `[2]_q²`. -/
theorem fibre_ne_dim4_s5_qdims (q : Kˣ) (hs : 2 < (s q : K)) :
    (s q) ^ 2 ≠ 4 ∧ (s q) ^ 2 ≠ q4 q := by
  obtain ⟨h1, h2⟩ := strict_order q hs
  exact ⟨ne_of_gt h1, ne_of_lt h2⟩

/-- **Bar normalisation.** For `1 < q`, a monomial shift `q^k [4]_q` is bar-even only for `k = 0`:
`q^k · [4]_q = (q⁻¹)^k · [4]_q` forces `k = 0`. This pins the balanced q-dimension `[4]_q` among the
fake-degree / generic-degree normalisations of the hook Specht module, which differ by `q^k`. -/
theorem bar_even_monomial_shift (q : Kˣ) (hq : 1 < (q : K)) (k : ℕ)
    (hbar : (q : K) ^ k * q4 q = ((q⁻¹ : Kˣ) : K) ^ k * q4 q) : k = 0 := by
  have hqi : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := mul_inv_val (R := K) q
  have hq0 : (0 : K) < q := by linarith
  have hqi0 : (0 : K) < ((q⁻¹ : Kˣ) : K) := by
    by_contra hneg
    push_neg at hneg
    have : (q : K) * ((q⁻¹ : Kˣ) : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hneg
    linarith
  have hqi1 : ((q⁻¹ : Kˣ) : K) < 1 := by nlinarith
  have hq4 : (0 : K) < q4 q := by
    unfold q4; positivity
  have hpow : (q : K) ^ k = ((q⁻¹ : Kˣ) : K) ^ k := mul_right_cancel₀ hq4.ne' hbar
  by_contra hk
  have hk' : k ≠ 0 := hk
  have a : (1 : K) < (q : K) ^ k := one_lt_pow₀ hq hk'
  have b : ((q⁻¹ : Kˣ) : K) ^ k < 1 := pow_lt_one₀ hqi0.le hqi1 hk'
  linarith

end Ordered

end QOU.StandardModel.WeinbergPeriodFamilyReduction
