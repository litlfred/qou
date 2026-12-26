import QOU.Transcendental.MathlibExt.MultipleZetaEuler.MzvTwoOne
import QOU.Transcendental.MathlibExt.PolylogAtRoots.LevelOne
import QOU.Transcendental.MathlibExt.PolylogAtRoots.OneValue

/-!
# The bound in small weight

* In weight `0` the only word is empty and its value is `1`, so the bound `D(0, N) = 1` holds for every level.
* At level `1` every letter has `ζ = 1`, so the values are the multiple zeta values. In weight `2` there is `ζ(2)`
  alone, and in weight `3` there are `ζ(3)` and `ζ(2, 1)`, which are equal by Euler. So the bounds `D(2, 1) = 1` and
  `D(3, 1) = 1` hold.

Archimedean step: T3 `deligneGoncharovBound_small`: the values at level `1` are the multiple zeta values.
-/

set_option autoImplicit false

open Filter Topology MZV

/-- **The bound of Deligne and Goncharov holds in small weight**: in weight `0` for every level, and at level `1` in the
weights `2` and `3`.

Cited result: arxiv-0810.1064v1#proposition:1 (part; missing: the weights above one at a general level) -/
theorem deligneGoncharovBound_small :
    (∀ N, DeligneGoncharovBound 0 N) ∧ DeligneGoncharovBound 2 1 ∧ DeligneGoncharovBound 3 1 := by
  refine ⟨fun N _ => ?_, fun _ => ?_, fun _ => ?_⟩
  · rw [dgNumber_zero]
    refine finrank_polylogSpan_le_one 1 fun l v hl hv => ?_
    obtain rfl := hl.of_weight_zero
    exact tendsto_nhds_unique hv tendsto_const_nhds
  · rw [dgNumber_two_one]
    refine finrank_polylogSpan_le_one (mzv [2] : ℂ) fun l v hl hv => ?_
    obtain ⟨m, hm, hw, rfl⟩ := value_level_one hl hv
    rw [word_weight_two hm.1 hm.2 hw]
  · rw [dgNumber_three_one]
    refine finrank_polylogSpan_le_one (mzv [3] : ℂ) fun l v hl hv => ?_
    obtain ⟨m, hm, hw, rfl⟩ := value_level_one hl hv
    rcases word_weight_three hm.1 hm.2 hw with rfl | rfl
    · rfl
    · rw [mzv_two_one]
