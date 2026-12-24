import QOU.Transcendental.Bridges.Gamma.GammaAtlas
import QOU.Core.GammaAtlas
import QOU.Transcendental.Bridges.Gamma.GammaRat

/-!
# `GammaAtlas`, step 2 of 3: `Gamma_add_nat`

Split from `QOU.Transcendental.Bridges.Gamma.GammaAtlas` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Gamma_add_nat
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaAtlas

open QOU.Core.GammaAtlas QOU.Core.GammaStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset


/-- `Γ(x + j) = c_j(x) Γ(x)` away from the poles. -/
theorem Gamma_add_nat (x : ℝ) (j : ℕ) (hc : ∀ i < j, x + i ≠ 0) :
    Real.Gamma (x + j) = (∏ i ∈ range j, (x + i)) * Real.Gamma x := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [prod_range_succ, Nat.cast_succ, ← add_assoc,
      Real.Gamma_add_one (hc j (Nat.lt_succ_self j)), ih fun i hi => hc i (by omega)]
    ring


end QOU.Transcendental.Bridges.Gamma.GammaAtlas
