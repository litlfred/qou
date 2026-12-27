/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogTypeNormal

/-!
# Differences of functions of log type

Archimedean step: T3 `IsLogType.sub`

Subtract the coefficients.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- The difference of two functions of log type is of log type. -/
theorem IsLogType.sub {f g : K → K} (hf : IsLogType log f) (hg : IsLogType log g) :
    IsLogType log fun x => f x - g x := by
  obtain ⟨d, c, v, -, hv, hf⟩ := hf.normal
  obtain ⟨d', c', v', -, hv', hg⟩ := hg.normal
  refine ⟨max d d', fun i m => c i m - c' i m, fun x h0 hx => ⟨fun i => v i x - v' i x,
    fun i => ?_, ?_⟩⟩
  · simpa only [sub_mul] using (hv i x h0 hx).sub (hv' i x h0 hx)
  · show f x - g x = ∑ i ∈ range (max d d'), (v i x - v' i x) * log x ^ i
    rw [hf _ (le_max_left _ _) x h0 hx, hg _ (le_max_right _ _) x h0 hx, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by ring

end MathlibExt.ColemanPolylog
