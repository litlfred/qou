import QOU.Transcendental.MathlibExt.Polylog.DilogBridge.PolylogTwoEqCLiTwo

/-!
# Bridge: `polylog 2` is QOU's complex dilogarithm `cLiTwo`

`Polylog.polylog 2` and `cLiTwo` are the same series
`∑ z^(n+1)/(n+1)²`, so they agree everywhere (both take the junk value `0`
off the closed disc). Kept out of `Polylog/Basic.lean` so that file stays
Mathlib-only.

Archimedean step: T2 polylog_two_eq_cLiTwo'

The earlier statements of this file are a chain of modules under
`DilogBridge/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

namespace Polylog

/-- `polylog 2` and `cLiTwo` are the same function. -/
theorem polylog_two_eq_cLiTwo' : polylog 2 = QOU.MathlibExt.cLiTwo :=
  funext polylog_two_eq_cLiTwo

end Polylog
