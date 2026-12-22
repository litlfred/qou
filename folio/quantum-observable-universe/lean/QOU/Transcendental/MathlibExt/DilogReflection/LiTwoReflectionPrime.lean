import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLogMulLogOneSubNhdsWithinLtOne
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `LiTwo_reflection'`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- **Brick B — the Euler reflection functional equation.**
    `Li₂(x) + Li₂(1-x) = π²/6 − log x·log(1-x)` for `0 < x < 1`.  The
    auxiliary `g = Li₂ x + Li₂(1-x) + log x·log(1-x)` is constant on `(0,1)`
    (`g' ≡ 0`), and its `x → 1⁻` boundary value is `π²/6`. -/
theorem LiTwo_reflection' (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) :
    LiTwo x + LiTwo (1 - x) = Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x) := by
  set g : ℝ → ℝ :=
    fun x => LiTwo x + LiTwo (1 - x) + Real.log x * Real.log (1 - x) with hg
  -- g is constant on Ioo 0 1
  have hconst : ∀ y ∈ Set.Ioo (0 : ℝ) 1, g y = g x := by
    intro y hy
    refine IsOpen.is_const_of_deriv_eq_zero isOpen_Ioo isPreconnected_Ioo ?_ ?_ hy ⟨hx0, hx1⟩
    · intro z hz
      exact (hasDerivAt_reflectionAux hz.1 hz.2).differentiableAt.differentiableWithinAt
    · intro z hz
      exact (hasDerivAt_reflectionAux hz.1 hz.2).deriv
  -- boundary value of g at x → 1⁻ is π²/6
  have hgtend : Tendsto g (𝓝[<] (1 : ℝ)) (𝓝 (Real.pi ^ 2 / 6)) := by
    have := (tendsto_LiTwo_nhdsWithin_lt_one.add
      tendsto_LiTwo_one_sub_nhdsWithin_lt_one).add
      tendsto_log_mul_log_one_sub_nhdsWithin_lt_one
    simpa using this
  -- but g ≡ g x near 1⁻, so g x = π²/6
  have hmem : Set.Ioo (0 : ℝ) 1 ∈ 𝓝[<] (1 : ℝ) := by
    have := inter_mem_nhdsWithin (Set.Iio (1 : ℝ))
      (Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num))
    rwa [Set.Iio_inter_Ioi] at this
  have hgconst : Tendsto g (𝓝[<] (1 : ℝ)) (𝓝 (g x)) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hmem] with y hy using (hconst y hy).symm
  have hgx : g x = Real.pi ^ 2 / 6 := tendsto_nhds_unique hgconst hgtend
  simp only [hg] at hgx
  linarith

end DilogReflection
