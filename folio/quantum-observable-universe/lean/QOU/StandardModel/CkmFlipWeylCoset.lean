/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Is the up coupling forced onto the second null line? The Weyl coset of the vacuum algebra

Let `E_s = (0, 1; -s, 0)` with `s² ≠ 1`, and let `X = (a, b; c, d)` with `ad - bc ≠ 0`.

* `preserving_is_diagonal`: if `Xᵀ E_s X = λ E_s` then `b = c = 0`. The symmetries of the vacuum
  algebra are the diagonal torus `T`. Its eigenlines are the two null lines of the cup.
* `reversing_is_antidiagonal`: if `Xᵀ E_s X = μ E_sᵀ` then `a = d = 0`. The maps onto the
  orientation reversal are the other coset of `T` in its normaliser: the Weyl coset.
* So the premise of `conj:ckm-hodge-dual-coupling` says exactly that **the up/down flip lies in the
  Weyl coset**, and its consequence "the up coupling is on the second null line" is the Weyl
  coset's action on the null lines.
* `weight_shift_is_lowering`: if `X` shifts the torus weight by one unit,
  `K X = k⁻² · X K` for `K = diag(k, k⁻¹)` with `k⁴ ≠ 1`, then `X` is a multiple of
  `F = (0, 0; 1, 0)`. This also sends `e₁` to the second null line, but it is degenerate (`μ = 0`).
* `torus_flip_no_phase`: a flip in `T` (such as the weak-strand swap, which acts as `σ = diag(1, -1)`)
  keeps `e₁` on its own line, so it gives no phase.
* `cup_map_in_weyl_coset`: the cup `E_s`, read as a map, is itself in the Weyl coset. At `s = 1` it is
  `ε = iσ₂`, the map that makes the conjugate Higgs `H̃ = iσ₂ H*` of the up-type Yukawa.
* `generic_flip_off_null`: `X = (1, 0; 1, 1)` sends `e₁` to `(1, 1)`, which is not null for `s ≠ 1`.
  The hop and positivity data alone allow it.
-/

namespace QOU.StandardModel.CkmFlipWeylCoset

variable {R : Type*} [CommRing R] [IsDomain R]

/-- `Xᵀ E_s X` for `X = (a, b; c, d)`, entry by entry. -/
def pull (s a b c d : R) : R × R × R × R :=
  ((1 - s) * a * c, a * d - s * b * c, b * c - s * a * d, (1 - s) * b * d)

/-- **The symmetries of the vacuum algebra are diagonal (`s² ≠ 1`).** -/
theorem preserving_is_diagonal (s a b c d l : R) (hs : s * s ≠ 1) (hdet : a * d - b * c ≠ 0)
    (h : pull s a b c d = (0, l, -s * l, 0)) : b = 0 ∧ c = 0 := by
  simp only [pull, Prod.mk.injEq] at h
  obtain ⟨h1, h2, h3, h4⟩ := h
  have hbc : b * c = 0 := by
    have : (1 - s * s) * (b * c) = 0 := by linear_combination h3 + s * h2
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hs))
  have hs1 : (1 - s) ≠ 0 := by
    intro h0; apply hs; have : s = 1 := by linear_combination -h0
    simp [this]
  have hac : a * c = 0 := by
    have : (1 - s) * (a * c) = 0 := by linear_combination h1
    exact (mul_eq_zero.mp this).resolve_left hs1
  have hbd : b * d = 0 := by
    have : (1 - s) * (b * d) = 0 := by linear_combination h4
    exact (mul_eq_zero.mp this).resolve_left hs1
  have had : a * d ≠ 0 := by intro h0; apply hdet; rw [h0, hbc]; ring
  have ha : a ≠ 0 := fun h0 => had (by rw [h0, zero_mul])
  have hd : d ≠ 0 := fun h0 => had (by rw [h0, mul_zero])
  exact ⟨(mul_eq_zero.mp hbd).resolve_right hd, (mul_eq_zero.mp hac).resolve_left ha⟩

/-- **The maps onto the orientation reversal are antidiagonal (`s² ≠ 1`).** -/
theorem reversing_is_antidiagonal (s a b c d m : R) (hs : s * s ≠ 1) (hdet : a * d - b * c ≠ 0)
    (h : pull s a b c d = (0, -s * m, m, 0)) : a = 0 ∧ d = 0 := by
  simp only [pull, Prod.mk.injEq] at h
  obtain ⟨h1, h2, h3, h4⟩ := h
  have had : a * d = 0 := by
    have : (1 - s * s) * (a * d) = 0 := by linear_combination h2 + s * h3
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hs))
  have hs1 : (1 - s) ≠ 0 := by
    intro h0; apply hs; have : s = 1 := by linear_combination -h0
    simp [this]
  have hac : a * c = 0 := by
    have : (1 - s) * (a * c) = 0 := by linear_combination h1
    exact (mul_eq_zero.mp this).resolve_left hs1
  have hbd : b * d = 0 := by
    have : (1 - s) * (b * d) = 0 := by linear_combination h4
    exact (mul_eq_zero.mp this).resolve_left hs1
  have hbc : b * c ≠ 0 := by intro h0; apply hdet; rw [had, h0]; ring
  have hb : b ≠ 0 := fun h0 => hbc (by rw [h0, zero_mul])
  have hc : c ≠ 0 := fun h0 => hbc (by rw [h0, mul_zero])
  exact ⟨(mul_eq_zero.mp hac).resolve_right hc, (mul_eq_zero.mp hbd).resolve_left hb⟩

/-- **A one-unit weight shift is a lowering operator (`k⁴ ≠ 1`).** With `K = diag(k, k')`,
`k k' = 1`, the relation `K X = k'² · X K` forces `X = (0, 0; c, 0)`. -/
theorem weight_shift_is_lowering (k k' a b c d : R) (hk : k * k' = 1) (hk4 : k ^ 4 ≠ 1)
    (h11 : k * a = k' ^ 2 * (a * k)) (h12 : k * b = k' ^ 2 * (b * k'))
    (h22 : k' * d = k' ^ 2 * (d * k')) : a = 0 ∧ b = 0 ∧ d = 0 := by
  have hk0 : k ≠ 0 := by intro h0; rw [h0, zero_mul] at hk; exact zero_ne_one hk
  have hk'0 : k' ≠ 0 := by intro h0; rw [h0, mul_zero] at hk; exact zero_ne_one hk
  have hk2 : k ^ 2 ≠ 1 := fun h => hk4 (by rw [show k ^ 4 = (k ^ 2) ^ 2 by ring, h]; ring)
  refine ⟨?_, ?_, ?_⟩
  · -- k a (1 - k'²) = 0 and k'² ≠ 1
    have : k * a * (1 - k' ^ 2) = 0 := by linear_combination h11
    have hk'2 : 1 - k' ^ 2 ≠ 0 := by
      intro h0; apply hk2
      have : k ^ 2 * (1 - k' ^ 2) = k ^ 2 - 1 := by linear_combination -(k * k' + 1) * hk
      rw [h0, mul_zero] at this; linear_combination -this
    exact (mul_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hk'2)).resolve_left hk0
  · -- b (k - k'³) = 0; multiply by k³: b (k⁴ - 1) = 0
    have : b * (k ^ 4 - 1) = 0 := by
      linear_combination k ^ 3 * h12 + b * (k ^ 2 * k' ^ 2 + k * k' + 1) * hk
    exact (mul_eq_zero.mp this).resolve_right (sub_ne_zero.mpr hk4)
  · -- k' d (1 - k'²) = 0
    have : k' * d * (1 - k' ^ 2) = 0 := by linear_combination h22
    have hk'2 : 1 - k' ^ 2 ≠ 0 := by
      intro h0; apply hk2
      have : k ^ 2 * (1 - k' ^ 2) = k ^ 2 - 1 := by linear_combination -(k * k' + 1) * hk
      rw [h0, mul_zero] at this; linear_combination -this
    exact (mul_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hk'2)).resolve_left hk'0

/-- **A flip in the torus gives no phase.** A diagonal `X` sends `(x, 0)` to `(a x, 0)`: the up step
stays on the real line. -/
theorem torus_flip_no_phase (a d x : R) : (a * x + 0 * 0, 0 * x + d * 0) = (a * x, 0) := by simp

/-- **A generic flip leaves the null lines.** `X = (1, 0; 1, 1)` sends `e₁` to `(1, 1)`, whose cup
with itself is `1 - s ≠ 0`. -/
theorem generic_flip_off_null (s : R) (hs : s ≠ 1) :
    (1 : R) * 1 - s * 1 * 1 ≠ 0 := by
  intro h; apply hs; linear_combination -h

/-- **The cup itself is in the Weyl coset.** Read as a map, `E_s = (0, 1; -s, 0)` satisfies
`E_sᵀ E_s E_s = -s · E_sᵀ`, has determinant `s`, and sends `e₁` to `(0, -s)` on the second null line.
At `s = 1` it is `ε = iσ₂`, the map of the conjugate Higgs `H̃ = iσ₂ H*`. -/
theorem cup_map_in_weyl_coset (s : R) :
    pull s 0 1 (-s) 0 = (0, -s * (-s), -s, 0) ∧ (0 : R) * 0 - 1 * (-s) = s ∧
    ((0 : R) * 1 + 1 * 0, -s * 1 + 0 * 0) = (0, -s) := by
  refine ⟨?_, by ring, by simp⟩
  simp only [pull, Prod.mk.injEq]; refine ⟨by ring, by ring, by ring, by ring⟩

end QOU.StandardModel.CkmFlipWeylCoset
