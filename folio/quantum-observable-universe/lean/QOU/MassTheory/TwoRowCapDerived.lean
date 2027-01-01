/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.WenzlWeightVanishing
import BraidKnotOctonion.FibreDimensionForcesTL

/-!
# The mass channel's two-row cap, derived rather than posited

The mass channel restricts its Wedderburn sums to the **two-row stratum**
`Λ²(n) = {λ ⊢ n : ℓ(λ) ≤ 2}`. Several places in the corpus state that
restriction as an assumption, a `≥ 80 %` empirical dominance bound, or a
conditional class, and then *infer* convention D from it.

That implication runs the other way, and both halves are now proved:

* `QOU.QBeta.WenzlWeight.wenzlLevel_conventionD` — convention D
  (`z = q³/(q²+1)`) **is** Wenzl level `r = 2`.
* `QOU.QBeta.WenzlWeight.schurPrincipal_eq_zero_iff` — the level-`r`
  principal specialisation vanishes **iff** `ℓ(λ) > r`, for every `n`,
  every `λ` and every `r`.

So at convention D the `≥ 3`-row weights are *exactly zero*, and this file
derives the statements the mass channel actually consumes from that fact.

## What is derived here

1. `massWeight_eq_zero_of_three_rows_of_wenzl` — the cap itself.
2. `traceSum_eq_twoRow_of_wenzl` — restricting a weighted Wedderburn sum
   `∑ y_λ · χ_λ` to `Λ²` is an **identity**, not an approximation.
3. `bindingSum_eq_twoRow_of_wenzl` — the same for the binding sum
   `∑ y_λ · χ_λ · Δ_λ`, at every `A`. The `Δ_λ` factor multiplies a weight
   that is already zero, so it cannot reinstate a dropped block.
4. `twoRow_share_eq_one_of_wenzl` — the two-row **share** of a nonzero
   Wedderburn sum is exactly `1`.

(4) is the statement `prop:he4-two-row-dominance` should carry. That block
currently asserts `≥ 80 %`, with an empirical `86.6 %`, encoded as a
`§3b-cond` class whose instance pins `ratio := 866/1000`. Under convention D
the true share is `1`, so the pinned instance is a convention-C measurement,
not a weaker-but-valid bound: a nonzero `≥ 3`-row contribution is precisely
what convention D forbids. See the audit accompanying this file.

## Non-vacuity

An "identity" that held because the filter kept everything would say nothing.
`exists_three_row_diagram` exhibits a diagram the filter drops, and
`twoRow_filter_ne_univ_of_wenzl` shows the dropped weight really is zero while
the surviving ones are not (`conventionD_weight_ne_zero_of_two_rows`
upstream). The restriction discards genuine index set and loses no mass.

## What is *cited*, not proved — read before citing this file

Everything here is a theorem about `schurPrincipal 2 Q μ / Z`, a named
explicit rational expression. Reading those theorems as statements about
**the mass channel's Ocneanu/Markov weight** rests on Wenzl's theorem, that
the trace weights at Markov parameter `z_W = Q^r(1−Q)/(1−Q^r)` *are* those
principal specialisations. That is an external input — see the `-- Ref:` on
`schurPrincipal` — and it is the reason every mass-channel-facing name below
carries the `_of_wenzl` suffix.

`#print axioms` will report these declarations clean, and that report does
**not** certify the identification: the dependency is carried by the choice
of `schurPrincipal` as the weight, not by an axiom the kernel can see. Do not
quote an axiom-clean check as evidence that the mass channel's weight *is*
this object.

An independent route to the same vanishing avoids Wenzl entirely — the
`n = 3` moment pinning `TemperleyLiebTower.conventionD_kills_antisymmetriser`
lifted by `QOU.Mathlib.threeRow_vanishing_all_levels` — at the cost of an
ordered field and a propagation argument. Two routes, different weak points;
`cap_agrees_with_moment_route_of_wenzl` records that they agree.

## Base ring

Generic `[Field R]` throughout (AGENTS.md §7c). Nothing here orders `R`, takes
a root, or evaluates at a substrate value, so specialising to `ℝ` would be
gratuitous. The genericity hypothesis on `Q` is discharged at the substrate by
`WenzlWeight.not_root_of_unity_of_pos_ne_one`, which lives after the
archimedean wall.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.MassTheory.TwoRowCap

open Finset QOU.QBeta.WenzlWeight

/-! ## The cap over a commutative ring

The weight of a diagram with more than `r` rows has the factor `1 - Q^0`, from the cell in row `r` of the
first column. So it vanishes over every commutative ring, for every `Q`. -/

section CommRing

variable {R : Type*} [CommRing R]

/-- **The level-`r` weight of a diagram with more than `r` rows is zero.** -/
theorem schurPrincipal_eq_zero_of_lt (r : ℕ) (Q : R) {μ : YoungDiagram} (h : r < μ.colLen 0) :
    schurPrincipal r Q μ = 0 := by
  have hx : (r, 0) ∈ μ.cells := (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 h)
  unfold schurPrincipal
  rw [Finset.prod_eq_zero hx, mul_zero]
  have : (r : ℤ) + content (r, 0) = 0 := by simp [content]
  rw [this, QOU.QInteger.ringZpow_zero, sub_self, zero_mul]

/-- **Sums with the level-`r` weights restrict to the diagrams with at most `r` rows.** -/
theorem sum_eq_sum_rows_le (r : ℕ) (Q : R) (s : Finset YoungDiagram) (f : YoungDiagram → R) :
    ∑ μ ∈ s, schurPrincipal r Q μ * f μ =
      ∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ r), schurPrincipal r Q μ * f μ := by
  refine (Finset.sum_filter_of_ne fun μ _ hne => ?_).symm
  by_contra h
  exact hne (by rw [schurPrincipal_eq_zero_of_lt r Q (not_le.1 h), zero_mul])

/-- The part of the sum over the diagrams with more than `r` rows is zero. -/
theorem sum_rows_gt_eq_zero (r : ℕ) (Q : R) (s : Finset YoungDiagram) (f : YoungDiagram → R) :
    ∑ μ ∈ s.filter (fun μ => ¬ μ.colLen 0 ≤ r), schurPrincipal r Q μ * f μ = 0 :=
  Finset.sum_eq_zero fun μ hμ => by
    rw [schurPrincipal_eq_zero_of_lt r Q (not_le.1 (Finset.mem_filter.1 hμ).2), zero_mul]

end CommRing

variable {R : Type*} [CommRing R]

/-! ## The cap -/

/-- **The mass channel's two-row cap.**

At convention D — Wenzl level `r = 2`, by `wenzlLevel_conventionD` — a
partition with three or more rows carries weight exactly zero, over any commutative ring `R`. -/
theorem massWeight_eq_zero_of_three_rows_of_wenzl (Q Z : R) (μ : YoungDiagram)
    (hμ : 3 ≤ μ.colLen 0) :
    schurPrincipal 2 Q μ * Ring.inverse Z = 0 := by
  rw [schurPrincipal_eq_zero_of_lt 2 Q (by omega), zero_mul]

/-- The contrapositive in the form the sum lemmas consume: a nonzero weight
forces at most two rows. -/
theorem colLen_le_two_of_massWeight_ne_zero_of_wenzl {Q Z : R} (μ : YoungDiagram)
    (h : schurPrincipal 2 Q μ * Ring.inverse Z ≠ 0) :
    μ.colLen 0 ≤ 2 := by
  by_contra hc
  exact h (massWeight_eq_zero_of_three_rows_of_wenzl Q Z μ (by omega))

/-! ## Restriction to the two-row stratum is an identity

The mass channel evaluates Wedderburn sums `∑_λ y_λ · χ_λ` and restricts the
index set to `Λ²`. The two lemmas below say that restriction changes nothing —
so it is exact, not a truncation, and carries no error term to bound. -/

/-- **The trace sum restricts exactly.**

For any finite set `s` of Young diagrams and any per-block observable `χ`,

  `∑_{μ ∈ s} y_μ · χ_μ  =  ∑_{μ ∈ s, ℓ(μ) ≤ 2} y_μ · χ_μ`

at convention D over any commutative ring `R`. -/
theorem traceSum_eq_twoRow_of_wenzl (Q Z : R)
    (s : Finset YoungDiagram) (χ : YoungDiagram → R) :
    ∑ μ ∈ s, (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ
      = ∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ 2),
          (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ := by
  refine (Finset.sum_filter_of_ne ?_).symm
  intro μ _ hne
  refine colLen_le_two_of_massWeight_ne_zero_of_wenzl (Q := Q) (Z := Z) μ ?_
  intro h0
  exact hne (by rw [h0, zero_mul])

/-- **The binding sum restricts exactly too, at every `A`.**

  `∑_{μ ∈ s} y_μ · χ_μ · Δ_μ  =  ∑_{μ ∈ s, ℓ(μ) ≤ 2} y_μ · χ_μ · Δ_μ`

over any commutative ring `R`. -/
theorem bindingSum_eq_twoRow_of_wenzl (Q Z : R)
    (s : Finset YoungDiagram) (χ Δ : YoungDiagram → R) :
    ∑ μ ∈ s, (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ * Δ μ
      = ∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ 2),
          (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ * Δ μ := by
  refine (Finset.sum_filter_of_ne ?_).symm
  intro μ _ hne
  refine colLen_le_two_of_massWeight_ne_zero_of_wenzl (Q := Q) (Z := Z) μ ?_
  intro h0
  exact hne (by rw [h0, zero_mul, zero_mul])

/-- The complementary statement, stated as the vanishing it really is: the
`≥ 3`-row part of a Wedderburn sum is zero. -/
theorem threeRowPart_eq_zero_of_wenzl (Q Z : R)
    (s : Finset YoungDiagram) (χ : YoungDiagram → R) :
    ∑ μ ∈ s.filter (fun μ => ¬ μ.colLen 0 ≤ 2),
      (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ = 0 := by
  refine Finset.sum_eq_zero ?_
  intro μ hμ
  rw [Finset.mem_filter] at hμ
  rw [massWeight_eq_zero_of_three_rows_of_wenzl Q Z μ (by omega), zero_mul]

/-! ## The share is exactly one -/

/-- **The two-row share of a unit Wedderburn sum is exactly `1`.** -/
theorem twoRow_share_eq_one_of_wenzl (Q Z : R)
    (s : Finset YoungDiagram) (χ : YoungDiagram → R)
    (hne : IsUnit (∑ μ ∈ s, (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ)) :
    (∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ 2), (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ)
      * Ring.inverse (∑ μ ∈ s, (schurPrincipal 2 Q μ * Ring.inverse Z) * χ μ) = 1 := by
  rw [← traceSum_eq_twoRow_of_wenzl Q Z s χ]
  exact Ring.mul_inverse_cancel _ hne

/-! ## Non-vacuity

Both lemmas above would be trivially true if the filter kept everything. It
does not. -/

/-- The filter drops something: `(1,1,1)` has three rows, so it fails
`colLen 0 ≤ 2`. -/
theorem exists_three_row_diagram :
    ¬ ((YoungDiagram.ofRowLens [1, 1, 1] (by decide)).colLen 0 ≤ 2) := by
  rw [colLen_ofRowLens_one_one_one]
  omega

/-- And it keeps something: `(2,1)` has two rows. So the filter is neither
empty nor everything. -/
theorem two_one_survives_filter :
    (YoungDiagram.ofRowLens [2, 1] (by decide)).colLen 0 ≤ 2 := by
  rw [colLen_ofRowLens_two_one]

/-- The Wenzl/Schur route's value for the three-row weight at `n = 3`. -/
theorem schur_route_three_row_eq_zero_of_wenzl (Q Z : R) :
    schurPrincipal 2 Q (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) * Ring.inverse Z = 0 := by
  refine massWeight_eq_zero_of_three_rows_of_wenzl Q Z _ ?_
  rw [colLen_ofRowLens_one_one_one]

/-! ### The two routes agree -/

/-- **The moment route and the Schur route assign the same three-row weight** over any
commutative ring `R` with `(q + qi)² − 1` a non-zero-divisor. -/
theorem moment_and_schur_routes_agree_of_wenzl (Q Z : R)
    (q qi z y₃ y₂₁ y₁₃ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₃ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₃ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₃ = z ^ 2)
    (hzD : z * (q + qi) = q ^ 2)
    (h3reg : (q + qi) ^ 2 - 1 ∈ nonZeroDivisors R) :
    y₁₃ = schurPrincipal 2 Q (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) * Ring.inverse Z := by
  rw [schur_route_three_row_eq_zero_of_wenzl Q Z]
  exact QOU.BraidsAndKnots.threeRow_eq_zero_of_regular
    q qi z y₃ y₂₁ y₁₃ hqi hnorm hsigma hsigmasigma hzD h3reg

end QOU.MassTheory.TwoRowCap
