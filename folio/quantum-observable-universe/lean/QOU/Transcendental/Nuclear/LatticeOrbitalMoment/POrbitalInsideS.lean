import QOU.Transcendental.Nuclear.LatticeOrbitalMoment.RmsRatioPOverSLtOne
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
import QOU.Core.LatticeOrbitalMoment

/-!
# `LatticeOrbitalMoment`, step 3 of 3: `p_orbital_inside_s`

Split from `QOU.Transcendental.Nuclear.LatticeOrbitalMoment` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 p_orbital_inside_s
-/


namespace QOU.Nuclear.LatticeOrbitalMoment


/-- The same ratio from two orbitals meeting the hypotheses: their mean square radii are
`1 + p` and `1 + p³`, so the 0p rms radius is the smaller one. -/
theorem p_orbital_inside_s {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) {w x fs fp : ℤ → ℝ} {bs bp : ℝ}
    (hs : LatticeOrbital w x fs (1 + p) bs) (hpo : LatticeOrbital w x fp (1 + p ^ 3) bp) :
    ∃ Ms Mp : ℝ, HasSum (fun k => w k * x k ^ 2 * fs k ^ 2) Ms ∧
      HasSum (fun k => w k * x k ^ 2 * fp k ^ 2) Mp ∧ Mp < Ms :=
  ⟨_, _, second_moment hs, second_moment hpo, by
    have := msr_strictAnti hp0 hp1 (show 1 < 3 by norm_num); simpa using this⟩


end QOU.Nuclear.LatticeOrbitalMoment
