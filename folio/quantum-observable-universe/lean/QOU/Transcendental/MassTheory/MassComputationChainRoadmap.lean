import Mathlib.Data.Real.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Defs
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.BraidsAndKnots.TypedCrossingsEncoding
import QOU.Core.MassComputationChainRoadmap

/-!
# Mass-computation chain stubs — m_n + higher atoms/isotopes: the archimedean step

The algebraic part of this module lives in `QOU.Core.MassComputationChainRoadmap` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: for $q > 1$ the geometric tower $\sum_k q^{-k}$ converges, which is the convergence of the $q$-Pochhammer factor. The rest of the roadmap is algebraic and lives in Core.

Archimedean step: T2 phi_q_converges_absolutely
-/

namespace QOU.MassComputationChain

-- Ref: [leitner2026] prop:typed-crossings-quark-content
-- Ref: [leitner2026] §four-term-pair-nucleon
--
-- The theorem discharging this gap, `typed_crossings_encoding_unique`, is
-- generic over `[Field A]` and so sits on the algebraic side of the §7c
-- wall: it now lives in `QOU.TypedCrossingsEncoding` (same namespace,
-- imported above). Moved out by bean `qou-q7cm` — it was the sole
-- generic-ring declaration in this archimedean roadmap, and the reason
-- `wall-side-correct` reported the file MIXED.

-- Ref: [habiro2004cyclotomic] Habiro ring and infinite cyclotomic completion
-- Ref: [yekutieli2015] Nonabelian Stokes theorem (Yekutieli)
/-- **Absolute convergence core of `Φ_q` (derived).**

The absolute convergence of the q-Pochhammer infinite product
`Φ_q(z) = ∏_{k≥1} (1 − q^{-k} z)^{-1}` rests on the summability of
the tail majorant `Σ_{k≥1} q^{-k}`.  For `q > 1` we have `0 < q⁻¹ < 1`,
so this is a convergent geometric series — proved here from Mathlib's
`summable_geometric_of_lt_one` (genuine analytic content, not a stub).
The full `Multipliable` statement for the product is tracked in
`QOU/MassEndomorphism/PhiQConvergence.lean`. -/
theorem phi_q_converges_absolutely
    (q : ℝ) (h_q : q > 1) :
    Summable (fun k : ℕ => (q⁻¹) ^ k) := by
  -- Ref: [habiro2004cyclotomic] §2 q-Pochhammer convergence
  have h0 : (0 : ℝ) ≤ q⁻¹ := by positivity
  have h1 : q⁻¹ < 1 := by
    rw [inv_lt_one_iff₀]
    right; exact h_q
  exact summable_geometric_of_lt_one h0 h1

-- Ref: [leitner2026] conj:brane-tower-z-habiro §"Level-selection rule"

-- Ref: [leitner2026] def:atom-knot-mass-derivation
-- Ref: [leitner2026] §recursive-atom-knot-atlas

-- Ref: [leitner2026] thm:frobenius-codim-universal

-- Ref: [wenzl1988] Hecke algebra Markov trace
-- Ref: [leitner2026] prop:wenzl-bridge-applicability-qou (closed in PR #436)

end QOU.MassComputationChain
