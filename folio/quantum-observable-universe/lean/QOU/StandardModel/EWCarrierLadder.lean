import QOU.StandardModel.WZMassFromLoop

/-!
# The trace ladder orders the even-twist carriers `W < Z < H`

The electroweak block assigns `W = σ⁴`, `Z = σ⁶`, `H = σ⁸` (two strands) and builds their
masses from the trace polynomials `2P_m(h)`, `m = 2, 3, 4`. This file proves:

* `ladder_order`: for `h ≠ 0`, `2P_2(h) < 2P_3(h) < 2P_4(h)`, so on the bare ladder the
  Higgs slot is the highest;
* `ladder_order_either_root`: the same at both roots `q`, `q⁻¹` of the loop equation, provided
  `d² ≠ 4`;
* `ladder_mirror`: each rung is the same at both roots.

What this does not prove: that the physical masses are the bare ladder. The corpus's Higgs
formula adds a factor `6/5` and a loop factor, neither derived. Ring-first, no division,
no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.EWCarrierLadder

open QOU.StandardModel.WZSlotFromMixing QOU.StandardModel.WZMassFromLoop

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- On the bare ladder, `W < Z < H`. -/
theorem ladder_order {h : R} (hh : h ≠ 0) :
    twoP 2 h < twoP 3 h ∧ twoP 3 h < twoP 4 h :=
  ⟨twoP_strictMono_step 2 hh, twoP_strictMono_step 3 hh⟩

/-- The order holds at both roots of the loop equation away from `d² = 4`. -/
theorem ladder_order_either_root {q qi : R} (hq : q * qi = 1)
    (hd : (q + qi) ^ 2 - 4 ≠ 0) :
    (twoP 2 (q - qi) < twoP 3 (q - qi) ∧ twoP 3 (q - qi) < twoP 4 (q - qi)) ∧
    (twoP 2 (qi - q) < twoP 3 (qi - q) ∧ twoP 3 (qi - q) < twoP 4 (qi - q)) :=
  ⟨⟨(charged_slot_forced_either_root 2 hq hd).1, (charged_slot_forced_either_root 3 hq hd).1⟩,
   ⟨(charged_slot_forced_either_root 2 hq hd).2, (charged_slot_forced_either_root 3 hq hd).2⟩⟩

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Each rung is the same at both roots. -/
theorem ladder_mirror (m : ℕ) (q qi : R) : twoP m (q - qi) = twoP m (qi - q) :=
  twoP_mirror m q qi

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Each rung is a polynomial in the loop value `d = q + qi`. -/
theorem ladder_of_loop (m : ℕ) {q qi : R} (hq : q * qi = 1) :
    twoP m (q - qi) = ∑ j ∈ Finset.range (m + 1),
      ((m + j).choose (2 * j) : R) * ((q + qi) ^ 2 - 4) ^ j :=
  twoP_of_loop m hq

/-- Bundle for `prop:ew-trace-ladder-order`: items 1 and 2 need only `q qi = 1`; the order
    (item 3) needs `d² ≠ 4` with `d = q + qi`. -/
theorem ladder_bundle {q qi : R} (hq : q * qi = 1) :
    (∀ m, twoP m (q - qi) = twoP m (qi - q)) ∧
    (∀ m, twoP m (q - qi) = ∑ j ∈ Finset.range (m + 1),
      ((m + j).choose (2 * j) : R) * ((q + qi) ^ 2 - 4) ^ j) ∧
    ((q + qi) ^ 2 - 4 ≠ 0 →
      (twoP 2 (q - qi) < twoP 3 (q - qi) ∧ twoP 3 (q - qi) < twoP 4 (q - qi)) ∧
      (twoP 2 (qi - q) < twoP 3 (qi - q) ∧ twoP 3 (qi - q) < twoP 4 (qi - q))) :=
  ⟨fun m => ladder_mirror m q qi, fun m => ladder_of_loop m hq,
   fun hd => ladder_order_either_root hq hd⟩

end QOU.StandardModel.EWCarrierLadder
