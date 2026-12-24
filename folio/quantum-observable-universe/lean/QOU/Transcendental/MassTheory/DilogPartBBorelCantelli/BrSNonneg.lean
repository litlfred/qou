import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed

/-!
# `DilogPartBBorelCantelli`, step 1 of 3: `brS_nonneg`

Split from `QOU.Transcendental.MassTheory.DilogPartBBorelCantelli` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBorelCantelli.lean`.

Archimedean step: T3 brS_nonneg
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology

variable {x q : ℝ}

/-- The resonance parameter `s := log(1/x)/log q` (`> 0` for `x ∈ (0,1)`, `q > 1`).  The
    branch index is `⌊s⌋`; the endpoint gap is governed by the fractional part `s − ⌊s⌋`. -/
noncomputable def brS (x q : ℝ) : ℝ := Real.log (1 / x) / Real.log q

theorem brS_nonneg (hx0 : 0 < x) (hx1 : x < 1) (hq1 : 1 < q) : 0 ≤ brS x q := by
  have h1x : (1 : ℝ) < 1 / x := by rw [lt_div_iff₀ hx0]; linarith
  exact le_of_lt (div_pos (Real.log_pos h1x) (Real.log_pos hq1))

end QOU.Archimedean
