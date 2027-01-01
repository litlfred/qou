/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Exchange and the neutron skin both lower a mirror splitting

Write `Z = z ^ 3`. The proton pairs are counted by `Z (Z - 1) = z ^ 6 - z ^ 3`, and the
exchange term removes `c (Z ^ (4/3) - Z) = c (z ^ 4 - z ^ 3)` from that count. The Coulomb
energy is the count times a factor `φ` that decreases with the proton radius.

In a mirror pair the nucleus with one proton more has the larger proton radius when the skin
is taken into account, and its partner the smaller one. `mirror_splitting_lt` shows that the
splitting with exchange and skin is then strictly below the splitting without them.

-- Ref: [nolen-schiffer1969] J. A. Nolen, J. P. Schiffer, Annu. Rev. Nucl. Sci. 19 (1969) 471-526.
-/

set_option autoImplicit false

namespace QOU.Nuclear.MirrorSplittingExchangeSkin

variable {R : Type*} [CommRing R]

/-- Twice the number of proton pairs, `Z (Z - 1)` at `Z = z ^ 3`. -/
def pairCount (z : R) : R := z ^ 3 * (z ^ 3 - 1)

/-- The exchange count `Z ^ (4/3) - Z` at `Z = z ^ 3`. -/
def exchangeCount (z : R) : R := z ^ 4 - z ^ 3

/-- The pair count with exchange of strength `c` removed. -/
def reducedCount (c z : R) : R := pairCount z - c * exchangeCount z

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The exchange count grows strictly with the charge, from one proton on. -/
theorem exchangeCount_lt {z w : R} (hz : 1 ≤ z) (hzw : z < w) :
    exchangeCount z < exchangeCount w := by
  have hz0 : 0 < z := by linarith
  have h3 : z ^ 3 < w ^ 3 := pow_lt_pow_left₀ hzw hz0.le (by norm_num)
  have h3z : 0 < z ^ 3 := pow_pos hz0 3
  have hw : 0 < w - 1 := by linarith
  have h1 : z ^ 3 * (z - 1) ≤ z ^ 3 * (w - 1) :=
    mul_le_mul_of_nonneg_left (by linarith) h3z.le
  have h2 : z ^ 3 * (w - 1) < w ^ 3 * (w - 1) := mul_lt_mul_of_pos_right h3 hw
  have e1 : exchangeCount z = z ^ 3 * (z - 1) := by unfold exchangeCount; ring
  have e2 : exchangeCount w = w ^ 3 * (w - 1) := by unfold exchangeCount; ring
  rw [e1, e2]
  exact lt_of_le_of_lt h1 h2

/-- For a strength at most one, exchange never removes more than all the pairs. -/
theorem reducedCount_nonneg {c z : R} (hc : c ≤ 1) (hz : 1 ≤ z) : 0 ≤ reducedCount c z := by
  have hz0 : 0 < z := by linarith
  have h1 : z ^ 3 ≤ z ^ 4 := pow_le_pow_right₀ hz (by norm_num)
  have h2 : z ^ 4 ≤ z ^ 6 := pow_le_pow_right₀ hz (by norm_num)
  have h3 : c * (z ^ 4 - z ^ 3) ≤ 1 * (z ^ 4 - z ^ 3) :=
    mul_le_mul_of_nonneg_right hc (by linarith)
  have e : reducedCount c z = (z ^ 6 - z ^ 3) - c * (z ^ 4 - z ^ 3) := by
    unfold reducedCount pairCount exchangeCount; ring
  rw [e]
  linarith

/-- The Slater strength `c = (5/4) (3 / (2 π)) ^ (2/3)` satisfies `256 π ^ 2 c ^ 3 = 1125`.
With `P` for `π ^ 2` and `9 < P` this gives `c < 1`. -/
theorem slater_strength_lt_one {c P : R} (h : 256 * P * c ^ 3 = 1125) (hP : 9 < P) : c < 1 := by
  by_contra hc
  have h1 : 1 ≤ c ^ 3 := one_le_pow₀ (not_lt.mp hc)
  have h2 : 256 * P * 1 ≤ 256 * P * c ^ 3 := mul_le_mul_of_nonneg_left h1 (by linarith)
  linarith

/-- **Exchange and the skin both lower a mirror splitting.** Take a pair of mirror nuclei with
charges `z ^ 3 < w ^ 3`, a common radius `r`, and proton radii `rz ≤ r ≤ rw` with the skin.
Let the energy factor `φ` be positive at `r` and not increase with the radius. Then the
splitting with exchange and skin is strictly below the splitting of the bare pair counts. -/
theorem mirror_splitting_lt {L : Type*} [Preorder L] {φ : L → R} (hφ : Antitone φ)
    {c z w : R} {r rz rw : L} (hr : 0 < φ r) (hc0 : 0 < c) (hc1 : c ≤ 1)
    (hz : 1 ≤ z) (hzw : z < w) (h1 : rz ≤ r) (h2 : r ≤ rw) :
    reducedCount c w * φ rw - reducedCount c z * φ rz
      < (pairCount w - pairCount z) * φ r := by
  have a1 : reducedCount c w * φ rw ≤ reducedCount c w * φ r :=
    mul_le_mul_of_nonneg_left (hφ h2) (reducedCount_nonneg hc1 (by linarith))
  have a2 : reducedCount c z * φ r ≤ reducedCount c z * φ rz :=
    mul_le_mul_of_nonneg_left (hφ h1) (reducedCount_nonneg hc1 hz)
  have a3 : 0 < c * (exchangeCount w - exchangeCount z) * φ r :=
    mul_pos (mul_pos hc0 (by linarith [exchangeCount_lt hz hzw])) hr
  have e : (pairCount w - pairCount z) * φ r
      - (reducedCount c w * φ r - reducedCount c z * φ r)
      = c * (exchangeCount w - exchangeCount z) * φ r := by
    unfold reducedCount; ring
  linarith

/-- The two effects separately: exchange at a common radius, and the skin without exchange. -/
theorem exchange_alone_and_skin_alone {L : Type*} [Preorder L] {φ : L → R} (hφ : Antitone φ)
    {c z w : R} {r rz rw : L} (hr : 0 < φ r) (hc0 : 0 < c)
    (hz : 1 ≤ z) (hzw : z < w) (h1 : rz ≤ r) (h2 : r ≤ rw) :
    reducedCount c w * φ r - reducedCount c z * φ r < (pairCount w - pairCount z) * φ r ∧
      pairCount w * φ rw - pairCount z * φ rz ≤ (pairCount w - pairCount z) * φ r := by
  constructor
  · have a3 : 0 < c * (exchangeCount w - exchangeCount z) * φ r :=
      mul_pos (mul_pos hc0 (by linarith [exchangeCount_lt hz hzw])) hr
    have e : (pairCount w - pairCount z) * φ r
        - (reducedCount c w * φ r - reducedCount c z * φ r)
        = c * (exchangeCount w - exchangeCount z) * φ r := by
      unfold reducedCount; ring
    linarith
  · have p : ∀ x : R, 1 ≤ x → 0 ≤ pairCount x := fun x hx =>
      mul_nonneg (pow_nonneg (by linarith) 3) (by linarith [one_le_pow₀ (n := 3) hx])
    have b1 := mul_le_mul_of_nonneg_left (hφ h2) (p w (by linarith))
    have b2 := mul_le_mul_of_nonneg_left (hφ h1) (p z hz)
    have e : (pairCount w - pairCount z) * φ r = pairCount w * φ r - pairCount z * φ r := by ring
    linarith

/-- A single proton distribution costs more when it is compressed: at a fixed pair count the
Coulomb energy does not fall when the proton radius shrinks. -/
theorem compression_raises {L : Type*} [Preorder L] {φ : L → R} (hφ : Antitone φ)
    {z : R} {r rz : L} (hz : 1 ≤ z) (h1 : rz ≤ r) :
    pairCount z * φ r ≤ pairCount z * φ rz :=
  mul_le_mul_of_nonneg_left (hφ h1)
    (mul_nonneg (pow_nonneg (by linarith) 3) (by linarith [one_le_pow₀ (n := 3) hz]))

/-- The bundle behind `prop:exchange-and-skin-lower-mirror-splitting`. -/
theorem exchange_and_skin_lower_mirror_splitting {L : Type*} [Preorder L] {φ : L → R}
    (hφ : Antitone φ) {c z w : R} {r rz rw : L} (hr : 0 < φ r) (hc0 : 0 < c) (hc1 : c ≤ 1)
    (hz : 1 ≤ z) (hzw : z < w) (h1 : rz ≤ r) (h2 : r ≤ rw) :
    (reducedCount c w * φ r - reducedCount c z * φ r < (pairCount w - pairCount z) * φ r) ∧
      (pairCount w * φ rw - pairCount z * φ rz ≤ (pairCount w - pairCount z) * φ r) ∧
      (reducedCount c w * φ rw - reducedCount c z * φ rz
        < (pairCount w - pairCount z) * φ r) ∧
      pairCount z * φ r ≤ pairCount z * φ rz :=
  ⟨(exchange_alone_and_skin_alone hφ hr hc0 hz hzw h1 h2).1,
    (exchange_alone_and_skin_alone hφ hr hc0 hz hzw h1 h2).2,
    mirror_splitting_lt hφ hr hc0 hc1 hz hzw h1 h2, compression_raises hφ hz h1⟩

end QOU.Nuclear.MirrorSplittingExchangeSkin
