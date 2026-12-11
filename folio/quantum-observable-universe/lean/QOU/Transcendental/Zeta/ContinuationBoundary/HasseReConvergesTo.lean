import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit
import QOU.Transcendental.Zeta.ContinuationBoundary.SummableEulerMajorant
import QOU.Transcendental.Zeta.ContinuationBoundary.Summable
import QOU.Transcendental.Zeta.ContinuationBoundary.Differentiable
import QOU.Transcendental.Zeta.ContinuationBoundary.Continuation
import QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationOfMathlib

/-!
# `hasse_re_convergesTo`

One link of `QOU.Transcendental.Zeta.ContinuationBoundary`:
Where analysis enters the continuation of `ζ`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 hasse_re_convergesTo
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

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
