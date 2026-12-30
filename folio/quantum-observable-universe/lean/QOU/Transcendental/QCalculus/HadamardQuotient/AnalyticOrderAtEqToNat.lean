import QOU.Transcendental.QCalculus.HadamardQuotient.CountableZeroIndex
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 7 of 14: `analyticOrderAt_eq_toNat`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticOrderAt_eq_toNat
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Enumeration
open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)
variable {f : ℂ → ℂ}

/-- For entire `f` with `f 0 ≠ 0`, the analytic order at `u` is `ord_u(f)` (finite). -/
theorem analyticOrderAt_eq_toNat (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (u : ℂ) :
    analyticOrderAt f u = ((zeroDivisor f u).toNat : ℕ∞) := by
  have hanf : AnalyticOnNhd ℂ f univ := fun z _ => hf.analyticAt z
  have h0 : analyticOrderAt f 0 ≠ ⊤ := by
    rw [analyticOrderAt_eq_zero.mpr (Or.inr hf0)]; exact ENat.zero_ne_top
  have hne : analyticOrderAt f u ≠ ⊤ :=
    hanf.analyticOrderAt_ne_top_of_isPreconnected isPreconnected_univ (mem_univ 0)
      (mem_univ u) h0
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp hne
  have hdiv : zeroDivisor f u = (meromorphicOrderAt f u).untop₀ :=
    MeromorphicOn.divisor_apply hanf.meromorphicOn (mem_univ u)
  rw [hdiv, (hf.analyticAt u).meromorphicOrderAt_eq, ← hn, ENat.map_coe]
  rfl

end Enumeration

end QOU.Mathlib.HadamardQuotient
