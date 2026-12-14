import QOU.StandardModel.WZSlotFromMixing

/-!
# The W/Z mass map depends only on the vacuum loop value

The block's mass map is built from `2P_m(h) = Σ_{j ≤ m} C(m+j, 2j) h^{2j}` with
`h = q - q⁻¹`. In braided monoidal terms `q` is a root of `t² + d t + 1` over the
vacuum ring, where `d` is the loop value, and the mirror swaps `q` and `q⁻¹`
(`QOU.PreTranscription.T2ChiralLoopRoot`). This file records three facts.

* `twoP_neg`: `2P_m` is even in `h`, so the mirror (`h ↦ -h`) does not change it.
* `h_sq_of_loop`: `h² = d² - 4`, so `2P_m(h) = Σ C(m+j, 2j) (d² - 4)^j`
  (`twoP_of_loop`). The mass map is a polynomial in the loop value `d` alone.
* `charged_slot_forced_either_root`: the step `2P_m < 2P_{m+1}` holds at both
  roots whenever `d² ≠ 4`, i.e. away from the branch points `d = ±2`.

So the W/Z slot conclusion of `WZSlotFromMixing` does not depend on which root is
chosen. The twist reading (`q^{2f}` increasing in `f`) does depend on it: for
the mirror root `q^{2f}` decreases. The mass-map premise should therefore be
read through `d`, not through the twist eigenvalue.

Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WZMassFromLoop

open Finset QOU.StandardModel.WZSlotFromMixing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `2P_m` is even in `h`: the mirror `h ↦ -h` leaves it unchanged. -/
theorem twoP_neg (m : ℕ) (h : R) : twoP m (-h) = twoP m h := by
  unfold twoP
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [pow_mul, pow_mul, neg_sq]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- With `q q⁻¹ = 1` and `d = -(q + q⁻¹)`, `h = q - q⁻¹` satisfies `h² = d² - 4`. -/
theorem h_sq_of_loop {q qi : R} (hq : q * qi = 1) :
    (q - qi) ^ 2 = (-(q + qi)) ^ 2 - 4 := by
  linear_combination -4 * hq

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The mass polynomial is a polynomial in the loop value `d` alone. -/
theorem twoP_of_loop (m : ℕ) {q qi : R} (hq : q * qi = 1) :
    twoP m (q - qi) =
      ∑ j ∈ range (m + 1), ((m + j).choose (2 * j) : R) * ((-(q + qi)) ^ 2 - 4) ^ j := by
  unfold twoP
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [pow_mul, h_sq_of_loop hq]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Both roots give the same mass polynomial. -/
theorem twoP_mirror (m : ℕ) (q qi : R) : twoP m (q - qi) = twoP m (qi - q) := by
  rw [← twoP_neg, neg_sub]

/-- Away from the branch points (`d² ≠ 4`) the mass step holds at both roots. -/
theorem charged_slot_forced_either_root (m : ℕ) {q qi : R} (hq : q * qi = 1)
    (hd : (-(q + qi)) ^ 2 - 4 ≠ 0) :
    twoP m (q - qi) < twoP (m + 1) (q - qi) ∧
      twoP m (qi - q) < twoP (m + 1) (qi - q) := by
  have hh : q - qi ≠ 0 := by
    intro h0
    apply hd
    rw [← h_sq_of_loop hq, h0]
    ring
  refine ⟨twoP_strictMono_step m hh, ?_⟩
  rw [← twoP_mirror m q qi, ← twoP_mirror (m + 1) q qi]
  exact twoP_strictMono_step m hh

end QOU.StandardModel.WZMassFromLoop
