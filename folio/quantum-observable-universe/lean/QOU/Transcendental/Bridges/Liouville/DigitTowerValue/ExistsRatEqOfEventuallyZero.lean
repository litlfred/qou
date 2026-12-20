import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.TendstoStage
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 3 of 14: `exists_rat_eq_of_eventuallyZero`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 exists_rat_eq_of_eventuallyZero
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- **Finitely many digits: rational.** -/
theorem exists_rat_eq_of_eventuallyZero {d : ℕ → Bool} (h : EventuallyZero d) :
    ∃ q : ℚ, liouvilleValue d = q := by
  obtain ⟨N, hN⟩ := stationary_of_eventuallyZero r h
  refine ⟨stage r d N, tendsto_nhds_unique (tendsto_stage d) ?_⟩
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  rw [hN n hn]
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
