import QOU.Transcendental.Zeta.ContinuationBoundary.HasseReConvergesTo
import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `ContinuationBoundary`, step 7 of 7: `hasse_im_convergesTo`

Split from `QOU.Transcendental.Zeta.ContinuationBoundary` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ContinuationBoundary.lean`, which holds step 1.

Archimedean step: T1 hasse_im_convergesTo
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

open QOU.Core.CutLimit in
/-- The imaginary part of the Hasse value is the located limit of the imaginary parts of its
partial sums. -/
theorem hasse_im_convergesTo (s : ℂ) :
    ConvergesTo (fun N : ℕ => (∑ n ∈ Finset.range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s).im)
      (hasse s).im := by
  obtain ⟨C, hC⟩ := QOU.Transcendental.Zeta.HasseRate.norm_tsum_sub_partial_le s
  refine convergesTo_of_rate (C := C) fun N => ?_
  rw [abs_sub_comm, ← Complex.sub_im]
  exact (Complex.abs_im_le_norm _).trans (hC N)

end QOU.Transcendental.Zeta.ContinuationBoundary
