import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasStrictFDerivAtUnitCubic

/-!
# `FiveTwoRootLabelling`, step 3 of 37: `hasDerivAt_realRoot`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_realRoot
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 3. `realRoot` is differentiable -/

/-- **`realRoot` is differentiable, with the implicit-function derivative.**

    d/dc realRoot c = −2·t·(1−t) / (3t² − 4ct + 2c + 1),    t = realRoot c

`hc : c < 1` is strict on purpose — see the module docstring. -/
theorem hasDerivAt_realRoot {c : ℝ} (hc : c < 3 / 2) :
    HasDerivAt realRoot
      (-(-2 * realRoot c ^ 2 + 2 * realRoot c)
        / (3 * realRoot c ^ 2 - 4 * c * realRoot c + 2 * c + 1)) c := by
  have hB : (3 * realRoot c ^ 2 - 4 * c * realRoot c + 2 * c + 1) ≠ 0 := by
    have h := unitCubic_deriv_ne_zero (realRoot_pos c) (realRoot_lt_one c)
      (unitCubic_realRoot c)
    intro hz
    exact h (by linarith)
  have hB' : ((-2 * realRoot c ^ 2 + 2 * realRoot c) • ContinuousLinearMap.fst ℝ ℝ ℝ
      + (3 * realRoot c ^ 2 - 4 * c * realRoot c + 2 * c + 1) • ContinuousLinearMap.snd ℝ ℝ ℝ)
      ((0 : ℝ), (1 : ℝ)) ≠ 0 := by simpa using hB
  obtain ⟨g, hg0, hgsol, hgd⟩ :=
    exists_hasDerivAt_implicit (hasStrictFDerivAt_unitCubic c (realRoot c))
      (by simpa using unitCubic_realRoot c) hB'
  -- the local solution IS `realRoot` near `c`: it is continuous, lands in `(0,1)`,
  -- and the root there is unique
  have hmem : ∀ᶠ x in 𝓝 c, g x ∈ Ioo (0 : ℝ) 1 := by
    refine hgd.continuousAt ?_
    rw [hg0]
    exact Ioo_mem_nhds (realRoot_pos c) (realRoot_lt_one c)
  have hlt : ∀ᶠ x in 𝓝 c, x < 3 / 2 := Iio_mem_nhds hc
  have heq : realRoot =ᶠ[𝓝 c] g := by
    filter_upwards [hgsol, hmem, hlt] with x hx1 hx2 hx3
    exact (eq_realRoot' hx3 hx2.1 hx1).symm
  have := hgd.congr_of_eventuallyEq heq
  simpa using this

end QOU.QBeta.FiveTwoDeformedSaddle
