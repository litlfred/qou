/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator

/-!
# The second-order GMO coefficient `ε` from a `q`-integer strange-rung law

Bean `qou-4065`. `FlavourFundamentalMultiplets.secondOrder_gmo_defect` adds the spurion term
`ε T A T` (with `T = diag(t, t, t_s)`) to the adjoint mass operator and finds that it moves
`4 m_K − 3 m_η − m_π` by `−2 ε (t − t_s)²`. Nothing there fixes `ε`.

## What this file proves

1. **`ε` is a second difference** (`spurion_second_difference`, `meson_gmo_second_difference`).
   Write `f n` for the mass of a meson state with `n` strange quark lines (`n = 0, 1, 2`), so
   `π ↦ f 0`, `K ↦ f 1`, and `η₈ ↦ (f 0 + 2 f 2)/3`. The cleared meson GMO combination is
   `−6 (f 2 − 2 f 1 + f 0)`. The spurion `ε T A T` is the law `f n = ε t^(2−n) t_sⁿ`, whose second
   difference is `ε (t − t_s)²`. So `ε (t − t_s)²` is the second difference of the strange-content
   mass law, and a structural law for `f` fixes `ε`.
2. **Every `q`-integer step gives the same sign** (`rung_second_diff`, `epsilon_sign_of_rung_law`).
   For the strange-rung law `f n = κ [a n + r]_q` of `CrossingEnergySecondOrderDiscriminator`
   (step `a ≥ 1`, base `r`), the second difference is `κ (qᵃ + q⁻ᵃ − 2) [a + r]_q`. For `1 < q` and
   `κ ≠ 0` it has the sign of the first difference `f 1 − f 0`. So `ε` has the sign of the
   kaon–pion splitting, for every step and base.
3. **The sign does not use the deck bit** (`qCheb_swap`): the ladder is unchanged by `q ↔ q⁻¹`.
4. **The size is not fixed** (`ratio_depends_on_step`): the ratio of the second difference to the
   first is `qᵃ + q⁻ᵃ − 2` at `r = 0`, which differs between the unit step and the two-step law.
   Main uses both laws and adopts neither in a content block, so the size of `ε` is a free input
   until the step is fixed.

Commutative-ring and ordered-ring algebra only. No measured value enters.
-/

namespace QOU.EightfoldWay.GmoEpsilonFromRungLaw

open QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator

section Ring

variable {R : Type*} [CommRing R]

/-- **Item 1, meson side.** With `π ↦ f₀`, `K ↦ f₁` and `η₈ ↦ (f₀ + 2 f₂)/3` (cleared by `3`),
the charge-averaged meson GMO combination is `−6` times the second difference. -/
theorem meson_gmo_second_difference (f0 f1 f2 : R) :
    mesonGmoAvgOp (3 * f0) (3 * f1) (3 * f1) (f0 + 2 * f2) = -6 * (f2 - 2 * f1 + f0) := by
  unfold mesonGmoAvgOp; ring

/-- **Item 1, spurion side.** The spurion law `f n = ε t^(2−n) t_sⁿ` has second difference
`ε (t − t_s)²`. -/
theorem spurion_second_difference (ε t ts : R) :
    ε * ts ^ 2 - 2 * (ε * t * ts) + ε * t ^ 2 = ε * (t - ts) ^ 2 := by ring

/-- The ladder is symmetric under `q ↔ q⁻¹`. -/
theorem qCheb_swap (q qi : R) : ∀ n, qCheb qi q n = qCheb q qi n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
    simp only [qCheb, loopD, qCheb_swap q qi n, qCheb_swap q qi (n + 1), add_comm qi q]

/-- Closed form: `(q − q⁻¹) [n]_q = qⁿ − q⁻ⁿ`. -/
theorem qCheb_closed (q qi : R) (hq : q * qi = 1) :
    ∀ n, (q - qi) * qCheb q qi n = q ^ n - qi ^ n
  | 0 => by simp [qCheb]
  | 1 => by simp [qCheb]
  | n + 2 => by
    have h0 := qCheb_closed q qi hq n
    have h1 := qCheb_closed q qi hq (n + 1)
    simp only [qCheb, loopD]
    linear_combination (q + qi) * h1 - h0 + (q ^ n - qi ^ n) * hq

/-- **Item 2, the identity.** `(q − q⁻¹)([k + 2a] − 2[k + a] + [k]) = (q − q⁻¹)(qᵃ + q⁻ᵃ − 2)[k + a]`. -/
theorem rung_second_diff_mul (q qi : R) (hq : q * qi = 1) (a k : ℕ) :
    (q - qi) * (qCheb q qi (k + 2 * a) - 2 * qCheb q qi (k + a) + qCheb q qi k) =
      (q - qi) * ((q ^ a + qi ^ a - 2) * qCheb q qi (k + a)) := by
  have c2 := qCheb_closed q qi hq (k + 2 * a)
  have c1 := qCheb_closed q qi hq (k + a)
  have c0 := qCheb_closed q qi hq k
  have hqa : q ^ a * qi ^ a = 1 := by rw [← mul_pow, hq, one_pow]
  have lhs : (q - qi) * (qCheb q qi (k + 2 * a) - 2 * qCheb q qi (k + a) + qCheb q qi k) =
      (q ^ (k + 2 * a) - qi ^ (k + 2 * a)) - 2 * (q ^ (k + a) - qi ^ (k + a)) +
        (q ^ k - qi ^ k) := by
    linear_combination c2 - 2 * c1 + c0
  have rhs : (q - qi) * ((q ^ a + qi ^ a - 2) * qCheb q qi (k + a)) =
      (q ^ a + qi ^ a - 2) * (q ^ (k + a) - qi ^ (k + a)) := by
    linear_combination (q ^ a + qi ^ a - 2) * c1
  rw [lhs, rhs]
  linear_combination (qi ^ k - q ^ k) * hqa

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Item 2.** For `1 < q`, the second difference of `n ↦ [a n + r]_q` across `n = 0, 1, 2` is
`(qᵃ + q⁻ᵃ − 2) [a + r]_q`. -/
theorem rung_second_diff (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) (a r : ℕ) :
    qCheb q qi (2 * a + r) - 2 * qCheb q qi (a + r) + qCheb q qi r =
      (q ^ a + qi ^ a - 2) * qCheb q qi (a + r) := by
  have hh : 0 < q - qi := (crossingH_and_loopD_strict_pos q qi hq1 hq).2.2.1
  have h := rung_second_diff_mul q qi hq a r
  rw [show r + 2 * a = 2 * a + r by ring, show r + a = a + r by ring] at h
  exact mul_left_cancel₀ hh.ne' h

/-- For `1 < q` and `1 ≤ a`, `0 < qᵃ + q⁻ᵃ − 2`. -/
theorem curvature_pos (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) (a : ℕ) (ha : 1 ≤ a) :
    0 < q ^ a + qi ^ a - 2 := by
  have hqi : 0 < qi := (crossingH_and_loopD_strict_pos q qi hq1 hq).1
  have hqa : 1 < q ^ a := one_lt_pow₀ hq1 (by omega)
  have hqia : 0 < qi ^ a := pow_pos hqi a
  have e : q ^ a + qi ^ a - 2 = (q ^ a - 1) ^ 2 * qi ^ a := by
    have : q ^ a * qi ^ a = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination (-(q ^ a) + 2) * this
  rw [e]
  exact mul_pos (pow_pos (sub_pos.mpr hqa) 2) hqia

/-- **Item 2, the sign.** For `1 < q`, `1 ≤ a` and `κ ≠ 0`, the law `f n = κ [a n + r]_q` has
second and first differences of the same sign: their product is positive. -/
theorem epsilon_sign_of_rung_law (q qi κ : R) (hq1 : 1 < q) (hq : q * qi = 1) (hκ : κ ≠ 0)
    (a r : ℕ) (ha : 1 ≤ a) :
    0 < (κ * qCheb q qi (2 * a + r) - 2 * (κ * qCheb q qi (a + r)) + κ * qCheb q qi r) *
        (κ * qCheb q qi (a + r) - κ * qCheb q qi r) := by
  have hd : 0 < loopD q qi - 2 := (crossingH_and_loopD_strict_pos q qi hq1 hq).2.2.2.2
  have mono := qCheb_pos_and_strictMono_of_gt_two q qi hd
  have hc := curvature_pos q qi hq1 hq a ha
  have hpos : 0 < qCheb q qi (a + r) := by
    obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
    have := mono (b + r)
    rw [show b + 1 + r = b + r + 1 by ring]
    exact lt_of_le_of_lt this.1 this.2
  have hgap : 0 < qCheb q qi (a + r) - qCheb q qi r := by
    obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
    have step : ∀ j, qCheb q qi r < qCheb q qi (j + 1 + r) := by
      intro j
      induction j with
      | zero => simpa [add_comm] using (mono r).2
      | succ j ih =>
        have := (mono (j + 1 + r)).2
        rw [show j + 1 + 1 + r = j + 1 + r + 1 by ring]
        exact lt_trans ih this
    exact sub_pos.mpr (step b)
  have e : (κ * qCheb q qi (2 * a + r) - 2 * (κ * qCheb q qi (a + r)) + κ * qCheb q qi r) *
      (κ * qCheb q qi (a + r) - κ * qCheb q qi r) =
      κ ^ 2 * ((q ^ a + qi ^ a - 2) * qCheb q qi (a + r)) *
        (qCheb q qi (a + r) - qCheb q qi r) := by
    rw [← rung_second_diff q qi hq1 hq a r]; ring
  rw [e]
  have hκ2 : 0 < κ ^ 2 := by positivity
  positivity

/-- **Item 4.** At base `r = 0` the ratio of second to first difference is `qᵃ + q⁻ᵃ − 2`:
`d − 2` for the unit step and `h²` for the two-step law. These differ for every `1 < q`, so the
size of `ε` depends on the step. -/
theorem ratio_depends_on_step (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) :
    (q ^ 1 + qi ^ 1 - 2 = loopD q qi - 2) ∧
      (q ^ 2 + qi ^ 2 - 2 = crossingH q qi ^ 2) ∧
      loopD q qi - 2 ≠ crossingH q qi ^ 2 := by
  refine ⟨by unfold loopD; ring, by unfold crossingH; linear_combination 2 * hq, ?_⟩
  intro h
  have hd2 := (loopD_and_crossingH_identities q qi hq).2.2
  have hd : 0 < loopD q qi - 2 := (crossingH_and_loopD_strict_pos q qi hq1 hq).2.2.2.2
  rw [← h] at hd2
  have : loopD q qi + 2 = 1 := mul_left_cancel₀ hd.ne' (by linear_combination hd2)
  linarith

end Ordered

end QOU.EightfoldWay.GmoEpsilonFromRungLaw
