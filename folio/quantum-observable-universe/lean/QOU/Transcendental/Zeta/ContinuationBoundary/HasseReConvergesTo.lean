import QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationOfMathlib
import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `ContinuationBoundary`, step 6 of 7: `hasse_re_convergesTo`

Split from `QOU.Transcendental.Zeta.ContinuationBoundary` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ContinuationBoundary.lean`, which holds step 1.

Archimedean step: T1 hasse_re_convergesTo
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-! ## The Hasse value as a located cut

`hasse s` is defined as an infinite sum. It is not a new transcendental quantity: its real and
imaginary parts are the located cuts (`QOU.Core.CutLimit.ConvergesTo`) of the explicit
rational-coefficient partial sums, with the explicit modulus `N ↦ C/(N+1)` of
`HasseRate.norm_tsum_sub_partial_le` (no ε–N limit is taken). -/

open QOU.Core.CutLimit in
/-- The real part of the Hasse value is the located limit of the real parts of its partial
sums. -/
theorem hasse_re_convergesTo (s : ℂ) :
    ConvergesTo (fun N : ℕ => (∑ n ∈ Finset.range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s).re)
      (hasse s).re := by
  obtain ⟨C, hC⟩ := QOU.Transcendental.Zeta.HasseRate.norm_tsum_sub_partial_le s
  refine convergesTo_of_rate (C := C) fun N => ?_
  rw [abs_sub_comm, ← Complex.sub_re]
  exact (Complex.abs_re_le_norm _).trans (hC N)

end QOU.Transcendental.Zeta.ContinuationBoundary
