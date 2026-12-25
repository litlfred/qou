/-
# Weighting bonds by TYPE does not escape the `b₃` exclusion

The merged `BrunnianTripleExhaustion` exhausts the A = 3 count-channel carrier
space, and names the one free ingredient: `def:crossing-energy` assigns **one
weight to every crossing**, which is what makes `μ` a bare count. The obvious
escape is to let the weight depend on the bond. **Production already does that,
and it does not help.**

## What production actually weights with

`canonical_braid_crossings.d_for_ctype` is the single owner of the Hecke shift a
crossing type denotes: `sigma ↦ 0`, `sigma_inv ↦ -h`, `averaged ↦ -h/2`, mapping
to the bond types `pp ↦ 0`, `nn ↦ -h`, `pn ↦ -h/2`. So `μ` in production is not
`c` but a **type-weighted** count `n_pp·w_pp + n_pn·w_pn + n_nn·w_nn` — the
uniformity this file's predecessor identified as free is *already* relaxed
there, one axis over.

The bond set is the **chain**, which `QOU.Mass.StrandLayoutForcesChain` proves is
forced by the strand layout rather than chosen.

## The arithmetic-mean relation, and what it buys

A chain on three nucleons depends on which one sits in the middle, so `μ(A = 3)`
is arrangement-dependent per isotope: `³H` gives `-3h/2` as `p-n-n` but `-h` as
`n-p-n`. **The isospin average is not**, and `avgTriple_order_independent_iff`
says exactly when:

    w_pp + w_nn = 2 w_pn .

Production satisfies it **exactly** (`0 + (-h) = 2·(-h/2)`), so `B̄(3)` is
well-defined even though neither isotope's chain is.

## And the same relation pins the ratio

`b₃/b₂` sees only `μ_triple/μ_pair`. On the mean locus `μ_triple = 2 w_pn` and
`μ_pair = w_pn`, so the ratio is **`2` identically** — independent of the weights
and of `h` (`ratio_eq_two_of_mean`, `bRatio_eq_neg_one_of_mean`). Hence

    b₃/b₂ = 2 - 3 = -1 ,

against the measured `+0.6411239316`: **wrong sign, 256 % off, and no choice of
deformation parameter moves it because `h` cancels.**

Ground ring: generic `[CommRing R] [Invertible (2 : R)]` (§7c), using no ordering
and no archimedean structure.

Beans `qou-brng`, `qou-48is`.
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

namespace QOU.Mass.TypeWeightedChainRatio

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- The chain multiplicity of `²H`: one `pn` bond. -/
def muPair (wpn : R) : R := wpn

/-- `A = 3` chain multiplicity with the heavier-unlike nucleon at an end —
`³H` as `p-n-n` gives `{pn, nn}`, `³He` as `p-p-n` gives `{pp, pn}` — isospin
averaged. -/
def muTripleMiddleHeavy (wpp wpn wnn : R) : R := (wpp + wnn + 2 * wpn) * ⅟(2 : R)

/-- `A = 3` chain multiplicity with the *like* pair split — `³H` as `n-p-n` gives
`{pn, pn}`, `³He` as `p-n-p` gives `{pn, pn}` — isospin averaged. -/
def muTripleMiddleLight (wpn : R) : R := 2 * wpn

/-- **The isospin average is arrangement-independent exactly on the
arithmetic-mean locus.** -/
theorem avgTriple_order_independent_iff (wpp wpn wnn : R) :
    muTripleMiddleHeavy wpp wpn wnn = muTripleMiddleLight wpn
      ↔ wpp + wnn = 2 * wpn := by
  unfold muTripleMiddleHeavy muTripleMiddleLight
  constructor
  · intro h
    calc wpp + wnn
        = (2 : R) * ((wpp + wnn + 2 * wpn) * ⅟(2 : R)) - 2 * wpn := by
            linear_combination (-(wpp + wnn + 2 * wpn)) * mul_invOf_self (2 : R)
      _ = (2 : R) * (2 * wpn) - 2 * wpn := by rw [h]
      _ = 2 * wpn := by ring
  · intro h
    rw [h]
    linear_combination (2 * wpn) * mul_invOf_self (2 : R)

/-- **On that locus the triple/pair ratio is `2`, identically.** -/
theorem ratio_eq_two_of_mean {wpp wnn : R} (wpn : Rˣ)
    (hmean : wpp + wnn = 2 * (wpn : R)) :
    muTripleMiddleHeavy wpp (wpn : R) wnn * (↑wpn⁻¹ : R) = 2 := by
  unfold muTripleMiddleHeavy
  rw [hmean]
  calc (2 * (wpn : R) + 2 * (wpn : R)) * ⅟(2 : R) * (↑wpn⁻¹ : R)
      = 2 * ((2 : R) * ⅟(2 : R)) * ((wpn : R) * (↑wpn⁻¹ : R)) := by ring
    _ = 2 := by rw [mul_invOf_self, wpn.mul_inv, mul_one, mul_one]

/-- **Hence `b₃/b₂ = -1` for every type weighting on the mean locus.** -/
theorem bRatio_eq_neg_one_of_mean {wpp wnn : R} (wpn : Rˣ)
    (hmean : wpp + wnn = 2 * (wpn : R)) :
    muTripleMiddleHeavy wpp (wpn : R) wnn * (↑wpn⁻¹ : R) - 3 = -1 := by
  rw [ratio_eq_two_of_mean wpn hmean]
  norm_num

/-- Production's own weights, in units of `h`: `pp = 0`, `pn = -1/2`, `nn = -1`
(`d_for_ctype`). They sit on the locus. -/
theorem production_weights_on_mean_locus :
    (0 : ℚ) + (-1) = 2 * (-1 / 2) := by norm_num

/-- Explicit `Invertible (2 : ℚ)` witness for the rational specialisation. -/
local instance : Invertible (2 : ℚ) := ⟨1 / 2, by norm_num, by norm_num⟩

/-- Unit witness for production's `pn = -1/2` weight in `ℚˣ`. -/
def negHalfUnit : ℚˣ := ⟨-1 / 2, -2, by norm_num, by norm_num⟩

/-- So production's type-weighted chain gives exactly `-1`. -/
theorem production_bRatio_eq_neg_one :
    muTripleMiddleHeavy (0 : ℚ) (negHalfUnit : ℚ) (-1) * (↑negHalfUnit⁻¹ : ℚ) - 3 = -1 :=
  bRatio_eq_neg_one_of_mean negHalfUnit production_weights_on_mean_locus

/-! ## The colour-weighted `pn` interface — the one weighting left, also excluded -/

omit [Invertible (2 : R)] in
/-- **An all-`pn` chain gives ratio `2` for ANY unit `pn` weight, with no locus
condition at all.** -/
theorem allPn_ratio_eq_two (wpn : Rˣ) :
    muTripleMiddleLight (wpn : R) * (↑wpn⁻¹ : R) = 2 := by
  unfold muTripleMiddleLight
  rw [mul_assoc, wpn.mul_inv, mul_one]

/-- `d_for_ctype "averaged_weighted"` is `-h(1/2 - δ/4)`, with `δ` the substrate
flavour split `(m_n - m_p)/M_N`. In units of `h`, that is the `pn` weight below. -/
def wpnColour (δ : R) : R := -(⅟(2 : R) - δ * ⅟(2 : R) ^ 2)

/-- **The colour-weighted interface sits OFF the arithmetic-mean locus, by
`δ/2`.** -/
theorem colourWeighted_off_locus (δ : R) :
    2 * wpnColour δ - ((0 : R) + (-1)) = δ * ⅟(2 : R) := by
  unfold wpnColour
  linear_combination (-1 + δ * ⅟(2 : R)) * mul_invOf_self (2 : R)

/-- On the locus exactly when `δ = 0`. -/
theorem colourWeighted_on_locus_iff (δ : R) :
    (0 : R) + (-1) = 2 * wpnColour δ ↔ δ = 0 := by
  constructor
  · intro h
    have h0 : 2 * wpnColour δ - ((0 : R) + (-1)) = 0 := by rw [← h, sub_self]
    rw [colourWeighted_off_locus] at h0
    calc δ = δ * (⅟(2 : R) * 2) := by rw [invOf_mul_self, mul_one]
      _ = (δ * ⅟(2 : R)) * 2 := by ring
      _ = 0 := by rw [h0, zero_mul]
  · intro h
    rw [h]
    unfold wpnColour
    linear_combination mul_invOf_self (2 : R)

/-- **The `middle-heavy` ratio under colour weighting is `(4 - δ)·(2 - δ)⁻¹`.** -/
theorem colourWeighted_ratio_middleHeavy {δ : R} (d wpn : Rˣ)
    (hd : (d : R) = 2 - δ) (hw : (wpn : R) = wpnColour δ) :
    muTripleMiddleHeavy 0 (wpn : R) (-1) * (↑wpn⁻¹ : R) = (4 - δ) * (↑d⁻¹ : R) := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have hwpn4 : (4 : R) * (wpn : R) = -(d : R) := by
    rw [hw, hd]
    unfold wpnColour
    linear_combination (-2 + δ * ((2 : R) * ⅟(2 : R) + 1)) * h2
  have h4inv2 : (4 : R) * ⅟(2 : R) ^ 2 = 1 := by
    calc (4 : R) * ⅟(2 : R) ^ 2 = ((2 : R) * ⅟(2 : R)) ^ 2 := by ring
      _ = 1 := by rw [h2, one_pow]
  have hmu4 : (4 : R) * muTripleMiddleHeavy 0 (wpn : R) (-1) = -(4 - δ) := by
    rw [hw]
    unfold muTripleMiddleHeavy wpnColour
    calc (4 : R) * ((0 + -1 + 2 * -(⅟(2 : R) - δ * ⅟(2 : R) ^ 2)) * ⅟(2 : R))
        = -2 * ((2 : R) * ⅟(2 : R)) -
            ((4 : R) * ⅟(2 : R) ^ 2) * (2 - δ * ((2 : R) * ⅟(2 : R))) := by ring
      _ = -(4 - δ) := by rw [h2, h4inv2]; ring
  have hcross : (4 : R) * (muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R)) =
      (4 : R) * ((4 - δ) * (wpn : R)) := by
    calc (4 : R) * (muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R))
        = ((4 : R) * muTripleMiddleHeavy 0 (wpn : R) (-1)) * (d : R) := by ring
      _ = -(4 - δ) * (d : R) := by rw [hmu4]
      _ = (4 - δ) * (-(d : R)) := by ring
      _ = (4 - δ) * ((4 : R) * (wpn : R)) := by rw [← hwpn4]
      _ = (4 : R) * ((4 - δ) * (wpn : R)) := by ring
  have hcross1 : muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R) = (4 - δ) * (wpn : R) := by
    have h4inv : ⅟(2 : R) ^ 2 * (4 : R) = 1 := by
      calc ⅟(2 : R) ^ 2 * (4 : R) = (⅟(2 : R) * 2) ^ 2 := by ring
        _ = 1 := by rw [invOf_mul_self, one_pow]
    calc muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R)
        = (⅟(2 : R) ^ 2 * (4 : R)) * (muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R)) := by
            rw [h4inv, one_mul]
      _ = ⅟(2 : R) ^ 2 * ((4 : R) * (muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R))) := by ring
      _ = ⅟(2 : R) ^ 2 * ((4 : R) * ((4 - δ) * (wpn : R))) := by rw [hcross]
      _ = (⅟(2 : R) ^ 2 * (4 : R)) * ((4 - δ) * (wpn : R)) := by ring
      _ = (4 - δ) * (wpn : R) := by rw [h4inv, one_mul]
  calc muTripleMiddleHeavy 0 (wpn : R) (-1) * (↑wpn⁻¹ : R)
      = muTripleMiddleHeavy 0 (wpn : R) (-1) * ((d : R) * (↑d⁻¹ : R)) * (↑wpn⁻¹ : R) := by
          rw [d.mul_inv, mul_one]
    _ = (muTripleMiddleHeavy 0 (wpn : R) (-1) * (d : R)) * (↑wpn⁻¹ : R) * (↑d⁻¹ : R) := by ring
    _ = ((4 - δ) * (wpn : R)) * (↑wpn⁻¹ : R) * (↑d⁻¹ : R) := by rw [hcross1]
    _ = (4 - δ) * ((wpn : R) * (↑wpn⁻¹ : R)) * (↑d⁻¹ : R) := by ring
    _ = (4 - δ) * (↑d⁻¹ : R) := by rw [wpn.mul_inv, mul_one]

/-- **Reaching the measured `b₃/b₂` would need `δ > 1`.** -/
theorem colourWeighted_target_forces_delta_gt_one :
    (1 : ℚ) < 4867718 / 3916903 ∧
      (4 - (4867718 : ℚ) / 3916903) / (2 - 4867718 / 3916903)
        = 3 + 950815 / 1483044 := by
  constructor <;> norm_num

end QOU.Mass.TypeWeightedChainRatio
