import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Archimedean.tau_leptonic_universality — algebraic tau leptonic universality

**Proposition** ([`prop:tau-leptonic-universality`](../../../quantum-observable-universe/predicted-spectra/tau-leptonic-universality.md)).

Algebraic formulation over any `[CommRing K]` / `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
with an explicit logarithmic symbol `logSym : K → K`:

* `phaseSpace logSym x = 1 − 8x + 8x³ − x⁴ − 12 x² · logSym x`
* `phaseSpace_at_zero` — `phaseSpace logSym 0 = 1` unconditionally (`0² = 0`).
* `phaseSpace_at_one` — `phaseSpace logSym 1 = 0` whenever `logSym 1 = 0`.
* `tau_leptonic_universality` — cancellation of the shared universal weak-vertex
  factor `weakVertexTraceSq` between `BR_e` and `BR_μ` leaves the pure phase-space
  ratio, stated without a fraction: `BR_e · f(m_μ²/m_τ²) = BR_μ · f(m_e²/m_τ²)`.

The real-logarithm specialisation `logSym = Real.log` lives behind the analytic
boundary in `QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal`.

-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md; bean `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- The leptonic-decay phase-space factor
`f(x) = 1 − 8x + 8x³ − x⁴ − 12 x² · logSym x` over any commutative ring `K` equipped with
a logarithmic symbol `logSym : K → K`. -/
def phaseSpace {K : Type*} [CommRing K] (logSym : K → K) (x : K) : K :=
  1 - 8 * x + 8 * x ^ 3 - x ^ 4 - 12 * x ^ 2 * logSym x

/-- Massless-daughter boundary value: `f(0) = 1` over any commutative ring `K` (since
`12 · 0² · logSym 0 = 0`). -/
-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md
theorem phaseSpace_at_zero {K : Type*} [CommRing K] (logSym : K → K) :
    phaseSpace logSym 0 = 1 := by
  simp [phaseSpace]

/-- Degenerate-daughter boundary value: `f(1) = 0` whenever `logSym 1 = 0`. -/
-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md
theorem phaseSpace_at_one {K : Type*} [CommRing K] (logSym : K → K)
    (hlog1 : logSym 1 = 0) :
    phaseSpace logSym 1 = 0 := by
  simp [phaseSpace, hlog1]

/-- Abstract factorised context for tau-leptonic universality over an ordered
commutative ring `K` with logarithmic symbol `logSym : K → K`. -/
class TauLeptonicContext (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (logSym : K → K) where
  -- Witness: computations/none
  /-- Electron rest mass parameter. -/
  m_e : K
  /-- Muon rest mass parameter. -/
  m_μ : K
  /-- Tau rest mass parameter. -/
  m_τ : K
  /-- Branching fraction `BR(τ → e ν̄_e ν_τ)`. -/
  BR_e : K
  /-- Branching fraction `BR(τ → μ ν̄_μ ν_τ)`. -/
  BR_μ : K
  /-- Positivity of electron mass. -/
  m_e_pos : 0 < m_e
  /-- Positivity of muon mass. -/
  m_μ_pos : 0 < m_μ
  /-- Positivity of tau mass. -/
  m_τ_pos : 0 < m_τ
  /-- Squared mass ratio `x_e = m_e² / m_τ²`. -/
  x_e : K
  /-- Squared mass ratio `x_μ = m_μ² / m_τ²`. -/
  x_μ : K
  /-- `x_e` is the squared mass ratio, with the denominator cleared. -/
  x_e_eq : x_e * m_τ ^ 2 = m_e ^ 2
  /-- `x_μ` is the squared mass ratio, with the denominator cleared. -/
  x_μ_eq : x_μ * m_τ ^ 2 = m_μ ^ 2
  /-- Non-vanishing of `BR_μ` so the branching ratio quotient is well-defined. -/
  BR_μ_ne_zero : BR_μ ≠ 0
  /-- Shared squared weak matrix element `|tr_Markov(T_{3,5})|²`. -/
  weakVertexTraceSq : K
  /-- Non-vanishing of `weakVertexTraceSq` so it cancels in the ratio. -/
  weakVertexTraceSq_ne_zero : weakVertexTraceSq ≠ 0
  /-- Factorisation for `τ → e`. -/
  BR_e_factored : BR_e = weakVertexTraceSq * phaseSpace logSym x_e
  /-- Factorisation for `τ → μ` with the same `weakVertexTraceSq`. -/
  BR_μ_factored : BR_μ = weakVertexTraceSq * phaseSpace logSym x_μ

/-- **Tau leptonic universality** ([`prop:tau-leptonic-universality`]): in the
factorised model, the shared `weakVertexTraceSq` cancels and the leptonic branching
fractions are in the ratio of the phase-space factors,
`BR_e · f(x_μ) = BR_μ · f(x_e)`. -/
-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md
theorem tau_leptonic_universality {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {logSym : K → K} [ctx : TauLeptonicContext K logSym] :
    ctx.BR_e * phaseSpace logSym ctx.x_μ = ctx.BR_μ * phaseSpace logSym ctx.x_e := by
  rw [ctx.BR_e_factored, ctx.BR_μ_factored]; ring

end QOU.Archimedean
