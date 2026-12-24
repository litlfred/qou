/-
# Definitions: the finite Kashaev sum and the asymptotic class

Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- `|1 - q^j|²` for `q = exp(2πi/N)`, written as the real number `2 - 2 cos (2π j / N)`. -/
noncomputable def kashaevFactor (N j : ℕ) : ℝ := 2 - 2 * Real.cos (2 * Real.pi * j / N)

/-- The `k`-th summand `|(q;q)_k|² = ∏_{j=1}^k |1 - q^j|²`. -/
noncomputable def kashaevTerm (N k : ℕ) : ℝ := ∏ j ∈ Icc 1 k, kashaevFactor N j

/-- Kashaev's invariant of `4₁` at `exp(2πi/N)`. -/
noncomputable def kashaevSum (N : ℕ) : ℝ := ∑ k ∈ range N, kashaevTerm N k

/-- **Conjecture class (cited; no instance here).** Leading asymptotic
`log K N = b·N + (3/2)·log N + c + r N` with `r N → 0` and `K N > 0`. For `K = ⟨4₁⟩_N` this is
the Andersen–Hansen / Garoufalidis–Zagier asymptotic with `b = Vol(4₁)/2π`,
`c = -(1/4) log 3`. The proof for `4₁` uses positivity of the summands (see above) and
Laplace's method; it is not formalised. -/
class KashaevAsymptotic (K : ℕ → ℝ) (b : ℝ) : Prop where
  pos : ∀ N : ℕ, 1 ≤ N → 0 < K N
  shape : ∃ (c : ℝ) (r : ℕ → ℝ), Tendsto r atTop (𝓝 0) ∧ ∀ N : ℕ, 1 ≤ N →
    Real.log (K N) = b * N + 3 / 2 * Real.log N + c + r N

end QOU.Transcendental.MassTheory.KashaevCarrier
