import QOU.Transcendental.FormalGroups.LogAdditivityDomain.ExpLogOneAddF
import QOU.Transcendental.FormalGroups.LogAdditivityDomain
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Core.MultiplicativeFormalGroupDomain

/-!
# `LogAdditivityDomain`, step 3 of 3: `log_F_defect_mem_period`

Split from `QOU.Transcendental.FormalGroups.LogAdditivityDomain` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `LogAdditivityDomain.lean`, which holds step 1.

Archimedean step: T3 log_F_defect_mem_period
-/

namespace QOU.Transcendental.FormalGroups.LogAdditivityDomain
open Complex Real QOU.Core.MultiplicativeFormalGroupDomain

theorem log_F_defect_mem_period {x y : ℂ} (hx : 1 + x ≠ 0) (hy : 1 + y ≠ 0) :
    ∃ n : ℤ, Complex.log (1 + F x y) =
      Complex.log (1 + x) + Complex.log (1 + y) + n * (2 * π * I) := by
  have h := exp_log_one_add_F hx hy
  rw [Complex.exp_eq_exp_iff_exists_int] at h
  obtain ⟨n, hn⟩ := h
  exact ⟨n, hn⟩

end QOU.Transcendental.FormalGroups.LogAdditivityDomain
