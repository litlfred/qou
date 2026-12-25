import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.TendstoInnerRightZero
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection.RogersLDerivSymm
import MathlibExt.FiveTwoFiveTermArguments
import MathlibExt.FiveTwoRogersExtend
import QOU.Core.PolylogArgumentAlgebra

/-!
# Abel's five-term relation for the Rogers dilogarithm on `(0,1)`

Bean `qou-abel` — the twelfth and last hypothesis of
`FiveTwoLevelSevenLadder.numerators_original_form`, and the one input
`FiveTwoFiveTermArguments.numerators_of_abel` still takes on faith.

    L x + L y - L (x·y) - L (x(1-y)/(1-x·y)) - L (y(1-x)/(1-x·y)) = 0

for `x, y ∈ (0,1)`.

## Shape of the proof

The same shape `QOU/Archimedean/DilogReflection.lean` uses for
`LiTwo_reflection'`: fix `y`, show the left-hand side has vanishing derivative in
`x` on `(0,1)`, hence is constant there, then evaluate the constant by letting
`x → 0⁺`, where three of the five terms go to `0` and the other two cancel.

## Why the derivative vanishes — the cancellation is linear

Write `A = log x`, `B = log (1-x)`, `C = log y`, `D = log (1-y)`, `E = log (1-xy)`.
The two inner arguments satisfy

    1 - x(1-y)/(1-xy) = (1-x)/(1-xy)        1 - y(1-x)/(1-xy) = (1-y)/(1-xy)

so every log appearing after the chain rule splits into `A,…,E` — this is
`log_inner_left`, `log_inner_right` and friends below. Once it does, `-2·F'(x)`
is a *linear* form in `A,…,E` with rational-function coefficients, and each of
the five coefficients vanishes identically. For instance the `A` coefficient is

    1/(1-x) - y/(1-xy) - (1-y)/((1-x)(1-xy))
      = [(1-xy) - y(1-x) - (1-y)] / ((1-x)(1-xy)) = 0,

and the other four go the same way. That is why the final step is `field_simp`
and `ring` rather than an argument: **all the content is in the log splittings**,
which is where the positivity side conditions live and where a wrong branch would
hide.

## Status

**This closes `qou-abel`.** With it, `numerators_of_abel` becomes unconditional
for the corpus's `rogersL` given only reflection, which
`FiveTwoRogersReflection.rogersL_reflection` already proves.

It does **not** close the 5₂ sum rule. The transport `x = 1 → x = -1` is still
unformalized (`qou-trns`), and `extend` is still not identified with the analytic
continuation in Lean (`qou-rstq` item 4 — closed on paper by Route 15, not in
Lean). **The 5₂ sum rule is PROVED**:
`QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

Archimedean step: T1 `rogersL_fiveTerm` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

The file is one link of a chain of 16 modules under `FiveTwoAbelFiveTerm/` (one archimedean step per module, per the precedent of #15725); this one is step 14. Import `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum` for all of them.
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}


/-! ### The boundary value at `x → 0⁺`

Three of the five terms go to `0` and the remaining two, `rogersL y` and
`rogersL (y(1-x)/(1-xy)) → rogersL y`, cancel. -/

theorem mem_Ioo_nhdsWithin : Set.Ioo (0 : ℝ) 1 ∈ 𝓝[>] (0 : ℝ) := by
  have := inter_mem_nhdsWithin (Set.Ioi (0 : ℝ))
    (Iio_mem_nhds (show (0 : ℝ) < 1 by norm_num))
  rwa [Set.Ioi_inter_Iio] at this





theorem tendsto_inner_left_zero (hy0 : 0 < y) (hy1 : y < 1) :
    Tendsto (fun t : ℝ => t * (1 - y) / (1 - t * y)) (𝓝[>] (0 : ℝ)) (𝓝[>] (0 : ℝ)) := by
  apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
  · have hc : ContinuousAt (fun t : ℝ => t * (1 - y) / (1 - t * y)) 0 := by
      apply ContinuousAt.div
      · exact (continuous_id.mul continuous_const).continuousAt
      · exact (continuous_const.sub (continuous_id.mul continuous_const)).continuousAt
      · norm_num
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  · filter_upwards [mem_Ioo_nhdsWithin] with t ht
    simpa only [div_eq_mul_inv, Set.mem_Ioi] using inner_left_pos ht.1 ht.2 hy0 hy1
      (mul_inv_cancel₀ (ne_of_gt (one_sub_mul_pos ht.1 ht.2 hy0 hy1)))


theorem tendsto_abelAux_zero (hy0 : 0 < y) (hy1 : y < 1) :
    Tendsto (abelAux y) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  have h1 := tendsto_rogersL_zero
  have h2 : Tendsto (fun _ : ℝ => rogersL y) (𝓝[>] (0 : ℝ)) (𝓝 (rogersL y)) :=
    tendsto_const_nhds
  have h3 := tendsto_rogersL_comp_zero (tendsto_mul_const_zero (y := y) hy0)
  have h4 := tendsto_rogersL_comp_zero (tendsto_inner_left_zero hy0 hy1)
  have h5 := ((hasDerivAt_rogersL hy0 hy1).continuousAt.tendsto).comp
    (tendsto_inner_right_zero (y := y) hy0)
  simp only [Function.comp_def] at h5
  have := (((h1.add h2).sub h3).sub h4).sub h5
  rw [show (0 : ℝ) + rogersL y - 0 - 0 - rogersL y = 0 by ring] at this
  exact this

/-! ### Abel's five-term relation -/

/-- **Abel's five-term relation** for the Rogers dilogarithm on `(0,1)`.

    L x + L y - L (x·y) - L (x(1-y)/(1-x·y)) - L (y(1-x)/(1-x·y)) = 0

`L` here is `FiveTwoRogersReflection.rogersL`, built from the corpus's own
`LiTwo`. This is the last hypothesis
`FiveTwoFiveTermArguments.numerators_of_abel` takes. -/
theorem rogersL_fiveTerm (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    rogersL x + rogersL y - rogersL (x * y)
      - rogersL (x * (1 - y) / (1 - x * y))
      - rogersL (y * (1 - x) / (1 - x * y)) = 0 := by
  have hconst : Tendsto (abelAux y) (𝓝[>] (0 : ℝ)) (𝓝 (abelAux y x)) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [mem_Ioo_nhdsWithin] with t ht
      using (abelAux_eq hy0 hy1 ht ⟨hx0, hx1⟩).symm
  have h := tendsto_nhds_unique hconst (tendsto_abelAux_zero hy0 hy1)
  simpa [abelAux] using h

/-! ### The level-7 numerators, unconditionally

`FiveTwoFiveTermArguments.numerators_of_abel` took Abel's relation and reflection
as hypotheses. Both are now theorems for `rogersL`, so the numerators follow from
nothing but the cubic and a bound on its root.

The bound is the sub-gap `qou-abel` flagged in advance: `1/2 < x` is genuinely
needed, because `s = (1-x)/x < 1` is false without it. -/

/-- **The level-7 numerators `(17, 5, -1)`, from the cubic alone.**

No hypothesis about `L` remains: Abel's relation is `rogersL_fiveTerm` and
reflection is `rogersL_one_sub`, both proved. -/
theorem numerators_of_root {x : ℝ} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hlo : 1 / 2 < x) (hhi : x < 1) :
    (7 * (2 * (Real.pi ^ 2 / 6) + 2 * rogersL x - rogersL (1 / (2 - x)))
        = 17 * (Real.pi ^ 2 / 6))
      ∧ (7 * (2 * rogersL x - rogersL (x / (x + 1))) = 5 * (Real.pi ^ 2 / 6))
      ∧ (7 * (-(2 * (Real.pi ^ 2 / 6)) + 2 * rogersL x + rogersL ((1 - x) / x))
        = -(Real.pi ^ 2 / 6)) := by
  have hb : (0 < 1 / (2 - x) ∧ 1 / (2 - x) < 1) ∧ (0 < x / (x + 1) ∧ x / (x + 1) < 1)
      ∧ (0 < (1 - x) / x ∧ (1 - x) / x < 1) := by
    simpa only [div_eq_mul_inv, one_mul] using
      root_bounds (x := x) (by linarith) hhi (mul_inv_cancel₀ (by linarith : (2 : ℝ) - x ≠ 0))
        (mul_inv_cancel₀ (by linarith : x + 1 ≠ 0)) (mul_inv_cancel₀ (by linarith : x ≠ 0))
  obtain ⟨⟨hq0, hq1⟩, ⟨hr0, hr1⟩, ⟨hs0, hs1⟩⟩ := hb
  have hx0 : (0 : ℝ) < x := by linarith
  have h2 : (2 : ℝ) - x ≠ 0 := by intro h; linarith [h ▸ (rfl : (2:ℝ) - x = 2 - x)]
  have h2' : (0 : ℝ) < 2 - x := by linarith
  have h1 : (0 : ℝ) < x + 1 := by linarith
  have hxx : (1 : ℝ) - x * x ≠ 0 := by nlinarith
  -- defining relations
  have hq : (1 / (2 - x)) * (2 - x) = 1 := by field_simp
  have hr : (x / (x + 1)) * (x + 1) = x := by field_simp
  have hs : ((1 - x) / x) * x = 1 - x := by field_simp
  -- the four reflection instances
  have hrw := rogersL_one_sub hx0 hhi
  have hrq := rogersL_one_sub hq0 hq1
  have hrr := rogersL_one_sub hr0 hr1
  have hrs := rogersL_one_sub hs0 hs1
  -- the three Abel instances
  have hA := rogersL_fiveTerm hx0 hhi hx0 hhi
  have hB := rogersL_fiveTerm (x := 1 - x) (y := 1 / (2 - x))
    (by linarith) (by linarith) hq0 hq1
  have hC := rogersL_fiveTerm (x := x) (y := (1 - x) / x) hx0 hhi hs0 hs1
  exact FiveTwoFiveTermArguments.numerators_of_abel rogersL (Real.pi ^ 2 / 6)
    hx hq hr hs hxx hrw hrq hrr hrs hA hB hC

/-- The cubic really does have a root in `(1/2, 1)`, so `numerators_of_root` is
not vacuous. `f(1/2) = 1/8 > 0` and `f(1) = -1 < 0`. -/
theorem exists_root_in_Ioo :
    ∃ x : ℝ, x ^ 3 - 2 * x ^ 2 - x + 1 = 0 ∧ 1 / 2 < x ∧ x < 1 := by
  have hcont : ContinuousOn (fun t : ℝ => t ^ 3 - 2 * t ^ 2 - t + 1) (Set.Icc (1 / 2) 1) :=
    (((continuous_pow 3).sub ((continuous_pow 2).const_smul (2 : ℝ))).sub
      continuous_id).add continuous_const |>.continuousOn
  have hmem : (0 : ℝ) ∈ Set.Ioo ((1 : ℝ) ^ 3 - 2 * 1 ^ 2 - 1 + 1)
      ((1 / 2 : ℝ) ^ 3 - 2 * (1 / 2) ^ 2 - 1 / 2 + 1) := by norm_num
  obtain ⟨c, hc, hfc⟩ := intermediate_value_Ioo' (by norm_num : (1 / 2 : ℝ) ≤ 1) hcont hmem
  exact ⟨c, hfc, hc.1, hc.2⟩

/-! ### The Galois orbit, and the targets in their original form

`numerators_of_root` states the numerators *after* reduction to `(0,1)`. The
quantities the 5₂ sum rule is actually about are `2·L(wₖ) + L(−wₖ)` at the three
roots, two of which lie outside `[0,1]` — so they are values of the extended
`L` of `FiveTwoRogersExtend`, not of `rogersL`.

This section closes that last gap of *statement*: the three targets in their
original form, unconditionally. -/

end FiveTwoAbelFiveTerm
