import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# Bridge: `polylog 2` is QOU's complex dilogarithm `cLiTwo`

`QOU.Transcendental.Polylog.polylog 2` and `cLiTwo` are the same series
`∑ z^(n+1)/(n+1)²`, so they agree everywhere (both take the junk value `0`
off the closed disc). Kept out of `Polylog/Basic.lean` so that file stays
Mathlib-only.
-/

namespace QOU.Transcendental.Polylog

/-- `Li₂` from the general polylogarithm equals QOU's complex dilogarithm
`cLiTwo`, at every `z ∈ ℂ` (in particular on the unit disc). -/
theorem polylog_two_eq_cLiTwo (z : ℂ) : polylog 2 z = QOU.MathlibExt.cLiTwo z := by
  rw [polylog, QOU.MathlibExt.cLiTwo]
  refine tsum_congr fun n => ?_
  push_cast
  rfl

/-- `polylog 2` and `cLiTwo` are the same function. -/
theorem polylog_two_eq_cLiTwo' : polylog 2 = QOU.MathlibExt.cLiTwo :=
  funext polylog_two_eq_cLiTwo

end QOU.Transcendental.Polylog
