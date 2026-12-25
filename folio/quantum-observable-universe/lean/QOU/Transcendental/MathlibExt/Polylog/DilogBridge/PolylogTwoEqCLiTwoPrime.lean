import QOU.Transcendental.MathlibExt.Polylog.DilogBridge
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm

/-!
# `DilogBridge`, step 2 of 2: `polylog_two_eq_cLiTwo'`

Split from `QOU.Transcendental.MathlibExt.Polylog.DilogBridge` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `DilogBridge.lean`, which holds step 1.

Archimedean step: T2 polylog_two_eq_cLiTwo'
-/

namespace Polylog

/-- `polylog 2` and `cLiTwo` are the same function. -/
theorem polylog_two_eq_cLiTwo' : polylog 2 = QOU.MathlibExt.cLiTwo :=
  funext polylog_two_eq_cLiTwo

end Polylog
