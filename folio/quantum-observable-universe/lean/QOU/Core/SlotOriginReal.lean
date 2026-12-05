import QOU.MassTheory.MTower.SlotOrigin
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# Gap 1: Archimedean `Real.rpow` & `Continuous`/`Real.log` Functional Equation (`ℝ`)

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.MTower.SlotOriginReal`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SlotOrigin.lean`.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotOrigin

theorem rpow_inj {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

end QOU.MTower.SlotOrigin
