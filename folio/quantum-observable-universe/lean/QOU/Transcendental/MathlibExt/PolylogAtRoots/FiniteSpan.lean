import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Span

/-!
# The span of the values has finite dimension

For `N ≥ 1` there are finitely many words of level `N` and weight `w`: the letters are positive integers of size at most
`w` with an `N`-th root of unity, and there are at most `w` of them. Each word has at most one value. So the span is
finite-dimensional and its dimension in `DeligneGoncharovBound` is a true dimension.

Archimedean step: T3 `finiteDimensional_polylogSpan`: a limit in `ℂ` is unique.
-/

set_option autoImplicit false

open Filter Topology

/-- **The span of the values is finite-dimensional** for every level `N ≥ 1` and every weight. -/
theorem finiteDimensional_polylogSpan (w : ℕ) {N : ℕ} (hN : 1 ≤ N) : FiniteDimensional ℚ (polylogSpan w N) := by
  refine FiniteDimensional.span_of_finite ℚ ?_
  refine ((IsPolylogWord.finite hN w).image fun l => limUnder atTop (polylogSum l)).subset ?_
  rintro v ⟨l, hl, hv⟩
  exact ⟨l, hl, hv.limUnder_eq⟩
