import QOU.MassTheory.MTower.SlotOrigin
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `rpow_inj`

One link of `QOU.Transcendental.MassTheory.MTower.SlotOriginReal`: injectivity of the real
power `x ↦ q ^ x` for `q > 1`. Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 rpow_inj
-/

set_option autoImplicit false

namespace QOU.MTower.SlotOrigin

theorem rpow_inj {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

end QOU.MTower.SlotOrigin
