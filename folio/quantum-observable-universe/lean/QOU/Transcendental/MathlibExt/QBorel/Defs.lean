/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic

/-!
# The theta function and the series in Morita's connection formula: definitions
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

/-- Morita's theta function `θ_q(x) = ∑_{n ∈ ℤ} q^{n(n-1)/2} x^n = (q, -x, -q/x; q)_∞`. -/
noncomputable def theta (q x : ℂ) : ℂ := jacobiTheta (-x / q) q

/-- The term `m` of `₁φ₁(0; b; p, z) = ∑ (-1)^m p^{m(m-1)/2} z^m / ((b; p)_m (p; p)_m)`. -/
noncomputable def phiTerm (p b z : ℂ) (m : ℕ) : ℂ :=
  (-1) ^ m * p ^ tri m * z ^ m / (cPoch p b m * qPoch p m)

end MathlibExt.QBorel
