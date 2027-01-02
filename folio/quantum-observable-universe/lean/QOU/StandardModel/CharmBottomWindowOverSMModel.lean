/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.EWChoicesOverSMModel

/-!
# The charm–bottom window is free over a model of S0–S2

Audit `docs/audits/2027-01-02-charm-bottom-window.md` (row 27 of the Selected-to-Derived list,
named choice F19).

**The window.** `def:heavy-quark-yukawa-boundary-locks` imposes the Clebsch and charm locks across
the quark–lepton window `M_Z (q² - 1)^(-k)`, `k ∈ [6, 8]`, and the comparison
`rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison` shows the bracket of readouts over the
three rungs `k = 6, 7, 8`, with its value column at `k = 7`. The axioms S0–S2 of
`def:standard-model` carry no Yukawa coupling and no rung, so they cannot select the window. Here
that is proved in Lean, the way `EWChoicesOverSMModel.rule1_free_over_model` does it.

**The readout of a window.** With one running transport of the ratio `y_b / y_τ` by a unit `r`
per rung (`ratioAt c r j = c · rʲ`), the lock `y_b = y_τ` at rung `a + i` fixes the value at
rung `0` to `r⁻⁽ᵃ⁺ⁱ⁾`. The window that starts at rung `a` reads the three values
`windowRead r a i = r⁻⁽ᵃ⁺ⁱ⁾`, `i = 0, 1, 2` (`windowRead_lock`).

**Free.** Two windows that start at different rungs `a ≠ b` are both met by the same transport,
and their readouts differ at every point as soon as `r` is not a root of unity
(`window_free`). Paired with the same model `SMModel s k` of S0–S2 (`sm_model`), this is
`window_free_over_model`; at the model over `ℚ` with `s = 2`, with the transport the model's own
Sweedler step `w = q² - 1 = 2¹² - 1` at the weak `q = s⁶`, nothing is assumed beyond the model
(`window_free_at_two`, windows `[6, 8]` and `[7, 9]`).

**No parity rule gives the window.** The bar involution fixes at most the parity of a rung
(`QouQk25KR14F19ReconciliationBridge.qou_qk25_bar_involution_fixes_at_most_parity`). A set of
rungs that is closed under `k ↦ k + 2` and contains `7` contains `9`, so it is never exactly
`{6, 7, 8}` (`parity_closed_ne_window`).

**The centre is F2's rung halved.** On the ladder `M(k) = M_Z · (w⁻¹)ᵏ`, a rung `k` with
`2k = k_R` is the geometric mean `M(k)² = M_Z · M(k_R)` (`geomMean_of_two_mul`). So the value
column `k = 7` is `k_R = 14` (F2) read through the Pati–Salam geometric mean, which gauge
`SU(4)_C` excludes (`QouQk25KR14F19ReconciliationBridge`); the centre moves with `k_R`
(`centre_moves_with_kR`). It is not an independent rule.

Everything is over `[CommRing R]` or `[IsDomain R]`. No placeholder proof, no new axiom, no
matrix type, no bundled linear map, no fraction, no measured value, no `classical`.
-/

set_option autoImplicit false

open QOU.QuantumUniverse QOU.StandardModel.StrandGrid
open QOU.StandardModel.EWChoicesOverSMModel

universe u

namespace QOU.StandardModel.CharmBottomWindowOverSMModel

section Window

variable {R : Type*} [CommRing R]

/-- The ratio `y_b / y_τ` at rung `j` under one transport by the factor `r` per rung, with value
`c` at rung `0`: `ρ(j) = c · rʲ`. A lock `y_b = y_τ` at rung `j` is `ρ(j) = 1`. -/
def ratioAt (c r : R) (j : ℕ) : R := c * r ^ j

/-- **The readout of the window that starts at rung `a`**: the value at rung `0` fixed by the
lock at rung `a + i`, for `i = 0, 1, 2`. -/
def windowRead (r : Rˣ) (a : ℕ) (i : Fin 3) : R := ((r⁻¹ : Rˣ) : R) ^ (a + (i : ℕ))

theorem unit_mul_inv (r : Rˣ) : (r : R) * ((r⁻¹ : Rˣ) : R) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

/-- `r⁻ⁿ · rⁿ = 1`. -/
theorem inv_pow_mul_pow (r : Rˣ) (n : ℕ) : ((r⁻¹ : Rˣ) : R) ^ n * (r : R) ^ n = 1 := by
  rw [← mul_pow, mul_comm, unit_mul_inv, one_pow]

/-- Each point of the window meets its lock. -/
theorem windowRead_lock (r : Rˣ) (a : ℕ) (i : Fin 3) :
    ratioAt (windowRead r a i) (r : R) (a + (i : ℕ)) = 1 :=
  inv_pow_mul_pow r _

/-- If `r⁻ⁿ = r⁻ᵐ` with `n < m`, then `r^(m - n) = 1`. -/
theorem pow_eq_one_of_inv_pow_eq (r : Rˣ) {n m : ℕ} (hnm : n < m)
    (h : ((r⁻¹ : Rˣ) : R) ^ n = ((r⁻¹ : Rˣ) : R) ^ m) : (r : R) ^ (m - n) = 1 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hnm
  have e : n + d + 1 - n = d + 1 := by omega
  rw [e]
  calc (r : R) ^ (d + 1)
      = (r : R) ^ (d + 1) * (((r⁻¹ : Rˣ) : R) ^ n * (r : R) ^ n) := by
        rw [inv_pow_mul_pow, mul_one]
    _ = (r : R) ^ (d + 1) * (((r⁻¹ : Rˣ) : R) ^ (n + d + 1) * (r : R) ^ n) := by rw [h]
    _ = ((r : R) * ((r⁻¹ : Rˣ) : R)) ^ (n + d + 1) := by ring
    _ = 1 := by rw [unit_mul_inv, one_pow]

/-- Different rungs give different values at rung `0` when `r` is not a root of unity. -/
theorem inv_pow_injective (r : Rˣ) (hr : ∀ m : ℕ, 0 < m → (r : R) ^ m ≠ 1) {n m : ℕ}
    (hnm : n ≠ m) : ((r⁻¹ : Rˣ) : R) ^ n ≠ ((r⁻¹ : Rˣ) : R) ^ m := by
  intro h
  rcases Nat.lt_or_gt_of_ne hnm with hlt | hlt
  · exact hr _ (Nat.sub_pos_of_lt hlt) (pow_eq_one_of_inv_pow_eq r hlt h)
  · exact hr _ (Nat.sub_pos_of_lt hlt) (pow_eq_one_of_inv_pow_eq r hlt h.symm)

/-- **The window is free.** For every proposition `P` with a proof, a transport `r` that is not
a root of unity and two starting rungs `a ≠ b`: both windows meet their locks at every point,
paired with `P`, and their readouts differ at every point. -/
theorem window_free (P : Prop) (hP : P) (r : Rˣ) (hr : ∀ m : ℕ, 0 < m → (r : R) ^ m ≠ 1)
    {a b : ℕ} (hab : a ≠ b) :
    (P ∧ ∀ i : Fin 3, ratioAt (windowRead r a i) (r : R) (a + (i : ℕ)) = 1) ∧
      (P ∧ ∀ i : Fin 3, ratioAt (windowRead r b i) (r : R) (b + (i : ℕ)) = 1) ∧
      ∀ i : Fin 3, windowRead r a i ≠ windowRead r b i :=
  ⟨⟨hP, windowRead_lock r a⟩, ⟨hP, windowRead_lock r b⟩, fun i =>
    inv_pow_injective r hr (by omega)⟩

end Window

/-! ## No parity rule gives the window -/

/-- **A parity-closed set of rungs is never the window.** If `S` is closed under `k ↦ k + 2`
(all the bar involution can see) and contains `7`, it contains `9`, which is outside `[6, 8]`. -/
theorem parity_closed_ne_window (S : ℕ → Prop) (hS : ∀ n, S n → S (n + 2)) :
    ¬ (∀ n, S n ↔ (6 ≤ n ∧ n ≤ 8)) := by
  intro h
  have h9 := (h 9).1 (hS 7 ((h 7).2 ⟨by norm_num, by norm_num⟩))
  omega

/-! ## The centre of the window is F2's rung halved -/

section Centre

variable {R : Type*} [CommRing R]

/-- The Sweedler ladder `M(k) = M_Z · (w⁻¹)ᵏ`. -/
def ladder (MZ : R) (w : Rˣ) (k : ℕ) : R := MZ * ((w⁻¹ : Rˣ) : R) ^ k

/-- **A rung with `2k = k_R` is the geometric mean** `M(k)² = M_Z · M(k_R)`. -/
theorem geomMean_of_two_mul (MZ : R) (w : Rˣ) {k kR : ℕ} (h : 2 * k = kR) :
    ladder MZ w k ^ 2 = MZ * ladder MZ w kR := by
  subst h; unfold ladder; ring

/-- **The centre moves with `k_R`.** Both `k_R = 14` with centre `7` and `k_R = 16` with centre
`8` meet the geometric-mean rule; the rule fixes the centre only once `k_R` (F2) is fixed. -/
theorem centre_moves_with_kR (MZ : R) (w : Rˣ) :
    ladder MZ w 7 ^ 2 = MZ * ladder MZ w 14 ∧ ladder MZ w 8 ^ 2 = MZ * ladder MZ w 16 :=
  ⟨geomMean_of_two_mul MZ w rfl, geomMean_of_two_mul MZ w rfl⟩

end Centre

/-! ## Over the model of S0–S2 -/

section OverModel

variable {K : Type u} [CommRing K] [IsDomain K] [IsPrincipalIdealRing K]

/-- **The window is free over the model**: the two windows, each paired with the same model
`SMModel s k` of S0–S2. -/
theorem window_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) (r : Kˣ)
    (hr : ∀ m : ℕ, 0 < m → (r : K) ^ m ≠ 1) {a b : ℕ} (hab : a ≠ b) :
    (SMModel s k ∧ ∀ i : Fin 3, ratioAt (windowRead r a i) (r : K) (a + (i : ℕ)) = 1) ∧
      (SMModel s k ∧ ∀ i : Fin 3, ratioAt (windowRead r b i) (r : K) (b + (i : ℕ)) = 1) ∧
      ∀ i : Fin 3, windowRead r a i ≠ windowRead r b i :=
  window_free (SMModel s k) (sm_model s hs hf hk) r hr hab

end OverModel

/-! ## The hypotheses are met: the model over `ℚ` with `s = 2` -/

section AtTwo

/-- `s = 2` as a unit of `ℚ`. -/
def two : ℚˣ := Units.mk0 2 two_ne_zero

theorem two_val : ((two : ℚˣ) : ℚ) = 2 := rfl

theorem two_generic : ∀ m : ℕ, 0 < m → IsUnit (((two : ℚˣ) : ℚ) ^ m - 1) := fun m hm => by
  rw [two_val, isUnit_iff_ne_zero]
  exact sub_ne_zero.2 (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hm.ne').ne'

/-- Over the field `ℚ` every module is free, hence flat. -/
theorem two_flat : (oneQDatum two).Flat := fun _ => inferInstance

/-- The model's Sweedler step at the weak `q = 2⁶`: `w = q² - 1 = 4095`, a unit of `ℚ`. -/
def sweedlerAtTwo : ℚˣ := Units.mk0 ((((two : ℚˣ) : ℚ) ^ 6) ^ 2 - 1) (by rw [two_val]; norm_num)

theorem sweedlerAtTwo_val : ((sweedlerAtTwo : ℚˣ) : ℚ) = 4095 := by
  show (((two : ℚˣ) : ℚ) ^ 6) ^ 2 - 1 = 4095
  rw [two_val]; norm_num

/-- `4095` is not a root of unity in `ℚ`. -/
theorem sweedlerAtTwo_not_root : ∀ m : ℕ, 0 < m → ((sweedlerAtTwo : ℚˣ) : ℚ) ^ m ≠ 1 :=
  fun m hm => by
    rw [sweedlerAtTwo_val]
    exact (one_lt_pow₀ (by norm_num : (1 : ℚ) < 4095) hm.ne').ne'

/-- **The window, with nothing assumed beyond the model** (`ℚ`, `s = 2`, `k = 1`, transport the
model's Sweedler step): the windows `[6, 8]` and `[7, 9]` are both paired with the model, and
their readouts differ at every point. -/
theorem window_free_at_two :
    (SMModel two 1 ∧ ∀ i : Fin 3,
        ratioAt (windowRead sweedlerAtTwo 6 i) ((sweedlerAtTwo : ℚˣ) : ℚ) (6 + (i : ℕ)) = 1) ∧
      (SMModel two 1 ∧ ∀ i : Fin 3,
        ratioAt (windowRead sweedlerAtTwo 7 i) ((sweedlerAtTwo : ℚˣ) : ℚ) (7 + (i : ℕ)) = 1) ∧
      ∀ i : Fin 3, windowRead sweedlerAtTwo 6 i ≠ (windowRead sweedlerAtTwo 7 i : ℚ) :=
  window_free_over_model two two_generic two_flat one_ne_zero sweedlerAtTwo
    sweedlerAtTwo_not_root (by norm_num)

end AtTwo

end QOU.StandardModel.CharmBottomWindowOverSMModel
