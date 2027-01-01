import Mathlib.Tactic
import QOU.StandardModel.HyperchargeWittClass
import QOU.StandardModel.HyperchargeScaleNotAnomalyFixed

/-!
# The centre cannot see the winding: the level-one glue holds at winding 5

Attack 2 of `docs/audits/2026-12-14-neutral-line-three-attacks.md` (claims W1, W2) on the neutral
line of `V` (former N42, now inside N12).

Winding `w` means the charge `Q_w = T₃ + (w/6) Y'` with `Y' = (2,2,2,-3,-3)`
(`HyperchargeScaleNotAnomalyFixed`). The quark doublet then has `y_Q = ∓ w/6`, and its abelian
label in the level-one metric group `U_1 = (ℤ/30, n ↦ n²/60)` of `HyperchargeWittClass` is
`n = 30 y_Q = ∓ 5w`. Since `glue_iff` is symmetric under `n ↦ -n`, the sign does not matter and we
use `label w = 5w`.

## Results

* `label_periodic`: `label (w + 6) = label w`. The label sees the winding only mod 6.
* `glue_at_winding_iff` (W1): the diagonal `ℤ/6` is isotropic at `label w` iff `w ≡ ±1 (mod 6)`.
* `faithful_periodic`: faithfulness (`w` odd and prime to 3) also sees `w` only mod 6.
* `centre_blind` (W2): a condition that depends only on `w mod 6` and holds at `w = -1` holds at
  `w = 5`.
* `five_glues_without_neutral_line`: winding 5 is faithful, glues at level one, and has no neutral
  line of `V`.

So the level-one glue, faithfulness, and any other condition stated on the centre `ℤ/6` cannot give
the neutral line. What separates `w = ±1` from `w = ±5` is the size of `w`, which the trace ratio
`3/8` measures (`Su3Su2U1Z6GroupAndCommutant`); that is a restatement, not a derivation.
Integer arithmetic only; no measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutralLineWindingCentreBlind

open QOU.StandardModel.HyperchargeWitt
open QOU.StandardModel.HyperchargeScaleNotAnomalyFixed

/-- The abelian label `5w ∈ ℤ/30` of the quark doublet at winding `w` (up to the sign `n ↦ -n`). -/
def label (w : ℤ) : ZMod 30 := 5 * (w : ZMod 30)

theorem label_periodic (w : ℤ) : label (w + 6) = label w := by
  unfold label
  push_cast
  have h30 : (30 : ZMod 30) = 0 := rfl
  linear_combination h30

theorem label_emod (w : ℤ) : label w = label (w % 6) := by
  have h := congrArg (Int.cast : ℤ → ZMod 30) (Int.emod_add_mul_ediv w 6)
  push_cast at h
  have h30 : (30 : ZMod 30) = 0 := rfl
  unfold label
  rw [← h]
  linear_combination (((w / 6 : ℤ) : ZMod 30)) * h30

/-- **W1.** Level-one isotropy at winding `w` holds iff `w ≡ ±1 (mod 6)`. -/
theorem glue_at_winding_iff (w : ℤ) :
    Isotropic (qf 1) (diagFamily (label w)) ↔ (w % 6 = 1 ∨ w % 6 = 5) := by
  rw [glue_iff, label_emod]
  have h0 : 0 ≤ w % 6 := Int.emod_nonneg _ (by norm_num)
  have h6 : w % 6 < 6 := Int.emod_lt_of_pos _ (by norm_num)
  generalize w % 6 = r at h0 h6 ⊢
  interval_cases r <;> unfold label <;> decide

/-- Faithfulness sees the winding only mod 6. -/
theorem faithful_periodic (w : ℤ) : Faithful (w + 6) ↔ Faithful w := by
  unfold Faithful
  constructor
  · rintro ⟨⟨k, hk⟩, h3⟩
    exact ⟨⟨k - 3, by omega⟩, fun ⟨m, hm⟩ => h3 ⟨m + 2, by omega⟩⟩
  · rintro ⟨⟨k, hk⟩, h3⟩
    exact ⟨⟨k + 3, by omega⟩, fun ⟨m, hm⟩ => h3 ⟨m - 2, by omega⟩⟩

/-- **W2.** A condition on the winding that sees it only mod 6 and holds at `-1` holds at `5`. -/
theorem centre_blind (P : ℤ → Prop) (hP : ∀ w, P (w + 6) ↔ P w) (h : P (-1)) : P 5 :=
  (hP (-1)).mpr h

/-- **Winding 5.** Faithful, glued at level one, and without a neutral line of `V`. -/
theorem five_glues_without_neutral_line :
    Faithful 5 ∧ Isotropic (qf 1) (diagFamily (label 5)) ∧
      ¬ (sixQV 1 5 = 0 ∨ sixQV (-1) 5 = 0) :=
  ⟨three_not_faithful_five_not_neutral.2.1, (glue_at_winding_iff 5).mpr (Or.inr (by norm_num)),
    three_not_faithful_five_not_neutral.2.2⟩

end QOU.StandardModel.NeutralLineWindingCentreBlind
