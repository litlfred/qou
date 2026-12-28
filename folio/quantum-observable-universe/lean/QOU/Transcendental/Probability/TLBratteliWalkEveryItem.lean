import QOU.Core.BratteliWalkOrdered
import QOU.Transcendental.Probability.TLBratteliWalkReversals

/-!
# The Temperley–Lieb Bratteli walk: every item in one theorem

Items 1 to 3 and the bound of item 4 hold over commutative rings, ordered where an inequality is stated.
The path measure of item 4 is over the real numbers.

Archimedean step: T3 tl_bratteli_every_item
-/

set_option autoImplicit false

namespace QOU.Core.QStepIdentities.BratteliProcess

open MeasureTheory Finset

universe u

/-- **`prop:tl-bratteli-walk`, every item.** For `t` in a commutative ring, `B(n+2) + B(n) = t B(n+1)`, and
where `t B(n+1)` has the inverse `w` the weights `B(n+2) w` and `B(n) w` add up to `1`. At `n = 1`,
`B 2 = t` and `B 3 = t² - 1`, so if `s` is the inverse of `t` the weights are `B 3 s²` and `s²`. At
`t = q + q⁻¹`, `(q - q⁻¹) B(n) = qⁿ - q⁻ⁿ`. Over an ordered commutative ring and for `q > 1`,
`0 ≤ 1/(1+q²) - p_down(n) ≤ q⁻²ⁿ` and, for `n ≥ 1`, `1/[2]² ≤ p_down(n)`. For real `q > 1` the walk with
these weights that starts at the vertex `0` is a probability measure on paths, and almost every path makes
infinitely many down steps. -/
theorem tl_bratteli_every_item :
    (∀ (R : Type u) [CommRing R] (t : R),
      (∀ n, bal t (n + 2) + bal t n = t * bal t (n + 1) ∧
        ∀ w, t * bal t (n + 1) * w = 1 → bal t (n + 2) * w + bal t n * w = 1) ∧
      (bal t 0 = 0 ∧ bal t 1 = 1 ∧ bal t 2 = t ∧ bal t 3 = t ^ 2 - 1) ∧
      (∀ s, t * s = 1 → t * bal t 2 * s ^ 2 = 1) ∧
      ∀ q q' : R, q * q' = 1 → t = q + q' →
        bal t 3 = q ^ 2 + 1 + q' ^ 2 ∧ ∀ n, (q - q') * bal t n = q ^ n - q' ^ n) ∧
    (∀ (R : Type u) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q q' v s w : R), 1 < q →
      q * q' = 1 → (1 + q ^ 2) * v = 1 → (q + q') * s = 1 → ∀ n : ℕ,
      (q + q') * bal (q + q') (n + 1) * w = 1 →
      (0 ≤ v - bal (q + q') n * w ∧ v - bal (q + q') n * w ≤ q' ^ (2 * n)) ∧
        (1 ≤ n → s ^ 2 ≤ bal (q + q') n * w)) ∧
    ∀ q : ℝ, 1 < q →
      (∀ k (x : Π _ : Iic k, ℕ), walkKernel q k x =
        ENNReal.ofReal (pDown q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
            Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ - 1) +
          ENNReal.ofReal (pUp q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
            Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ + 1)) ∧
      IsProbabilityMeasure (walkMeasure q) ∧
      (∀ᵐ ω ∂(walkMeasure q), ω 0 = 0) ∧
      ∀ᵐ ω ∂(walkMeasure q), ∀ N, ∃ n ≥ N, ω (n + 1) + 1 = ω n := by
  refine ⟨fun R _ t => ⟨fun n => ⟨walk_sum t n, fun w hw => up_add_down t w n hw⟩, ?_, fun s hs => ?_, ?_⟩,
    fun R _ _ _ q q' v s w hq hqq hv hs n hw => down_bounds hq hqq hv hs n hw, fun q hq => ?_⟩
  · exact ⟨rfl, rfl, (walk_one t).1, (walk_one t).2.1⟩
  · rw [(walk_one t).1]; linear_combination (t * s + 1) * hs
  · rintro q q' h rfl
    exact ⟨by rw [(walk_one _).2.1]; linear_combination 2 * h, bal_closed h⟩
  · obtain ⟨-, h1, h2, h3⟩ := tl_bratteli_walk_statement hq
    refine ⟨h1, h2, ?_, h3⟩
    -- the coordinate `0` of the trajectory is the starting point
    have hm := congrFun (congrArg DFunLike.coe
      (ProbabilityTheory.Kernel.traj_map_frestrictLe_of_le (X := fun _ : ℕ => ℕ) (κ := walkKernel q) (le_refl 0)))
      (fun _ => 0)
    rw [ProbabilityTheory.Kernel.map_apply _ (Preorder.measurable_frestrictLe 0),
      ProbabilityTheory.Kernel.deterministic_apply] at hm
    have h : ∀ᵐ z ∂((walkMeasure q).map (Preorder.frestrictLe (π := fun _ : ℕ => ℕ) 0)),
        z ⟨0, mem_Iic.2 le_rfl⟩ = 0 := by
      rw [walkMeasure, hm, ae_dirac_eq]; rfl
    exact ae_of_ae_map (Preorder.measurable_frestrictLe 0).aemeasurable h

end QOU.Core.QStepIdentities.BratteliProcess
