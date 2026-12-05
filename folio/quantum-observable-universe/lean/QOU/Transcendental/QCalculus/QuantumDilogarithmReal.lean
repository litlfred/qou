/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QCalculus.BraidKnot.QuantumDilogarithm
import QOU.Core.QuantumDilogTrunc

/-!
# `QOU.Transcendental.QCalculus.QuantumDilogarithmReal` — Archimedean `ℝ` Specialisation

Archimedean `ℝ`-valued companion to `QCalculus.BraidKnot.QuantumDilogarithm` (`Refs: qou-dk7p`),
living inside `QOU/Transcendental/` with **zero `opaque`s**.

Evaluates the `N`-step real product `phiQRealTrunc N q z = ∏_{k=1}^N (1 - q^{-k} z)⁻¹` and the
`N`-step symmetric `q`-dilogarithm partial sum `li2QRealTrunc N q z = ∑_{n=1}^N z^n / (n [n]_q)`,
recording `phiQRealTrunc_at_zero = 1`, `li2QRealTrunc_at_zero = 0`, `towerTermRealTrunc_at_zero = 0`,
and the archimedean disambiguation `phiQRealTrunc N q 0 ≠ towerTermRealTrunc N q 0` for all `N, q`.

All of this is finite algebra: the definitions and lemmas live over any commutative ring in
`QOU.Core.QuantumDilogTrunc`, and this file names their `ℝ` instances. It holds no
archimedean statement of its own (no limit, no transcendental function).

-- Ref: [kashaev1997] Kashaev, Lett. Math. Phys. 39 (1997) 269–275
-- Ref: [leitner2026] prop:mass-endomorphism-tower
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RealSpec

/-! The truncations are finite sums and products, defined over any commutative ring in
`QOU.Core.QuantumDilogTrunc` (inverses by `Ring.inverse`; the tower term over an ordered
commutative ring); the `ℝ` versions below are those definitions at `K = ℝ`, where
`Ring.inverse` is `⁻¹`, and the lemmas about them are re-exported from
Core, the old lemma names kept as aliases. -/

export QOU.Core.QuantumDilogTrunc (phiQTrunc_at_zero li2QTrunc_at_zero towerTermTrunc_at_zero
  phiQTrunc_ne_li2QTrunc phiQTrunc_at_zero_ne_towerTermTrunc_at_zero)

/-- Symmetric real `q`-bracket `[n]_q = ∑_{j=0}^{n-1} q^{n - 1 - 2j}` (`[1]_q = 1`). -/
noncomputable abbrev qBracketReal (q : ℝ) (n : ℕ) : ℝ := QOU.Core.QuantumDilogTrunc.qBracketSym q n

/-- Finite real product approximant `Φ_q^{[N]}(z) = ∏_{k=1}^N (1 - q^{-k} z)⁻¹` (`0 opaque`s). -/
noncomputable abbrev phiQRealTrunc (N : ℕ) (q z : ℝ) : ℝ := QOU.Core.QuantumDilogTrunc.phiQTrunc N q z

/-- Finite real partial sum `Li₂^{q,[N]}(z) = ∑_{n=1}^N z^n / (n [n]_q)` (`0 opaque`s). -/
noncomputable abbrev li2QRealTrunc (N : ℕ) (q z : ℝ) : ℝ := QOU.Core.QuantumDilogTrunc.li2QTrunc N q z

/-- Canonical real tower partial sum `-Li₂^{q,[N]}(-|V|)`. -/
noncomputable abbrev towerTermRealTrunc (N : ℕ) (q V : ℝ) : ℝ := QOU.Core.QuantumDilogTrunc.towerTermTrunc N q V

/-- `Φ_q^{[N]}(0) = 1` (old name; generic statement in Core). -/
alias phiQRealTrunc_at_zero := QOU.Core.QuantumDilogTrunc.phiQTrunc_at_zero
/-- `Li₂^{q,[N]}(0) = 0` (old name; generic statement in Core). -/
alias li2QRealTrunc_at_zero := QOU.Core.QuantumDilogTrunc.li2QTrunc_at_zero
/-- The tower term vanishes at `0` (old name; generic statement in Core). -/
alias towerTermRealTrunc_at_zero := QOU.Core.QuantumDilogTrunc.towerTermTrunc_at_zero
/-- `Φ_q^{[N]}(z) ≠ −Li₂^{q,[N]}(−z)` as functions (old name; generic statement in Core). -/
alias phiQRealTrunc_ne_li2QRealTrunc := QOU.Core.QuantumDilogTrunc.phiQTrunc_ne_li2QTrunc
/-- At `0` the product differs from the tower term (old name; generic statement in Core). -/
alias phiQRealTrunc_at_zero_ne_towerTermRealTrunc_at_zero :=
  QOU.Core.QuantumDilogTrunc.phiQTrunc_at_zero_ne_towerTermTrunc_at_zero

end QOU.BraidKnot.RealSpec
