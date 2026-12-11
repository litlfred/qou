import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# `polylog_two_eq_cLiTwo`

One link of `QOU.Transcendental.MathlibExt.Polylog.DilogBridge`:
Bridge: `polylog 2` is QOU's complex dilogarithm `cLiTwo`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 polylog_two_eq_cLiTwo
-/

namespace Polylog

/-- `Li₂` from the general polylogarithm equals QOU's complex dilogarithm
`cLiTwo`, at every `z ∈ ℂ` (in particular on the unit disc). -/
theorem polylog_two_eq_cLiTwo (z : ℂ) : polylog 2 z = QOU.MathlibExt.cLiTwo z := by
  rw [polylog, QOU.MathlibExt.cLiTwo]
  refine tsum_congr fun n => ?_
  push_cast
  rfl

end Polylog
