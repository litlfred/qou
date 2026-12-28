import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# QOU.SchurWeyl.OcneanuWeightColourPoint — the colour point of the one Ocneanu trace

Bean `qou-z4wf`, test T8 (preregistered there before this file was written). Owner card
2026-12-13, *"3: Full tower, HOMFLY skein"*: the colour sector is read off the one Hecke tower under
the two-parameter (HOMFLY) Markov trace; the two-row (flavour) and three-row (colour) sectors are two
specialisations of that one trace, not two chosen categories.

## What is already in the corpus, and what this file adds

`OcneanuMarkovTraceEveryZ` already proves, over a commutative ring, that the Ocneanu weight at the
level-`r` Markov parameter `z_r = Q^r/(q·[r]_Q)`, `Q = q²`, **is** Wenzl's level-`r` weight
(`ocneanuWeight_wenzlZR`), and over a field for generic `q` that the Ocneanu weight is a Markov
trace at every `z` (`markov_ocneanuWeight`). This file reuses that bridge and adds the two facts at
the colour point `r = 3`, `z₃ = q⁵/(1 + q² + q⁴)`, in ring form with unit hypotheses:

* `ocneanuWeight_colourPoint_eq_zero_of_four_rows`: every shape with four or more rows has weight
  zero (the cell `(3,0)` has numerator `(Q³ − Q³)·[3]_Q⁻¹ = 0`), no genericity needed;
* `ocneanuWeight_colourPoint_oneCubed_isUnit`: the colour singlet `(1,1,1)` has a unit weight, so it
  survives in any nontrivial ring.

Plus `wenzlZR_succ`: `z_{N+1} = q^{2N+1}/[N+1]_{q²}`, the form in which the colour point is quoted.

## Base ring (§7c)

Generic `[CommRing R]`, with unit hypotheses in place of `≠ 0` (owner card 2026-12-04, "Yes, unit
hypotheses"); inverses are `Ring.inverse`. No field, no ordering, no `ℝ`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-- Ref: [crampe-poulain-dandecy2020] https://arxiv.org/abs/2001.11372
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.QBeta.WenzlWeight

variable {R : Type*} [CommRing R]

/-- The level-`(N+1)` Markov parameter is `q^{2N+1}/[N+1]_{q²}` for a unit `q`. -/
theorem wenzlZR_succ (q : R) (hq : IsUnit q) (N : ℕ) :
    wenzlZR q (N + 1) = q ^ (2 * N + 1) * Ring.inverse (levelBracket (N + 1) (q ^ 2)) := by
  have hq1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  unfold wenzlZR
  rw [Ring.mul_inverse_rev]
  linear_combination (norm := ring1)
    (q ^ (2 * N + 1) * Ring.inverse (levelBracket (N + 1) (q ^ 2))) * hq1

/-- `[3]_Q = 1 + Q + Q²`. -/
theorem levelBracket_three (Q : R) : levelBracket 3 Q = 1 + Q + Q ^ 2 := by
  simp [levelBracket, Finset.sum_range_succ]

/-- **At the colour point `z₃`, every shape with four or more rows has weight zero.** Needs `q`
and `[3]_{q²}` to be units, and nothing about the hook denominators. -/
theorem ocneanuWeight_colourPoint_eq_zero_of_four_rows (q : R) (hq : IsUnit q)
    (hS : IsUnit (levelBracket 3 (q ^ 2))) (mu : YoungDiagram) (h : 0 < mu.rowLen 3) :
    ocneanuWeight q (wenzlZR q 3) mu = 0 := by
  have hmem : (3, 0) ∈ mu.cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    exact h
  have hzero := Finset.prod_eq_zero (f := fun c : ℕ × ℕ =>
      q ^ (2 * c.1) * (q ^ 2 - 1 - q * wenzlZR q 3) + q ^ (2 * c.2 + 1) * wenzlZR q 3)
    hmem (by
      simp only
      rw [ocneanuNumFactor_wenzlZR q hq hS 3 0]
      simp)
  rw [ocneanuWeight, hzero, zero_mul]

/-- Hook lengths of the column `(1³)`: `3, 2, 1`. -/
private theorem hook_oneCubed_colour :
    hookLength (ofRowLens [1, 1, 1] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (1, 0) = 2 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (2, 0) = 1 := by decide

/-- **The colour singlet `(1,1,1)` has a unit weight at the colour point**, given that `q`,
`[3]_{q²}` and the three hook denominators `q² − 1`, `q⁴ − 1`, `q⁶ − 1` are units. -/
theorem ocneanuWeight_colourPoint_oneCubed_isUnit (q : R) (hq : IsUnit q)
    (hS : IsUnit (levelBracket 3 (q ^ 2))) (h2 : IsUnit (q ^ 2 - 1))
    (h4 : IsUnit (q ^ 4 - 1)) (h6 : IsUnit (q ^ 6 - 1)) :
    IsUnit (ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide))) := by
  obtain ⟨k0, k1, k2⟩ := hook_oneCubed_colour
  have hc : (YoungDiagram.ofRowLens [1, 1, 1] (by decide)).cells = {(0, 0), (1, 0), (2, 0)} := by
    decide
  rw [ocneanuWeight, hc, Finset.prod_insert (by decide), Finset.prod_insert (by decide),
    Finset.prod_singleton, Finset.prod_insert (by decide), Finset.prod_insert (by decide),
    Finset.prod_singleton]
  rw [k0, k1, k2]
  dsimp only
  rw [ocneanuNumFactor_wenzlZR q hq hS 0 0, ocneanuNumFactor_wenzlZR q hq hS 1 0,
    ocneanuNumFactor_wenzlZR q hq hS 2 0]
  have hu : IsUnit (Ring.inverse (levelBracket 3 (q ^ 2))) := hS.ringInverse
  have e0 : (q ^ 2) ^ (3 + 0) - (q ^ 2) ^ 0 = q ^ 6 - 1 := by ring
  have e1 : (q ^ 2) ^ (3 + 0) - (q ^ 2) ^ 1 = q ^ 2 * (q ^ 4 - 1) := by ring
  have e2 : (q ^ 2) ^ (3 + 0) - (q ^ 2) ^ 2 = q ^ 4 * (q ^ 2 - 1) := by ring
  have d : q ^ (2 * 3) - 1 = q ^ 6 - 1 ∧ q ^ (2 * 2) - 1 = q ^ 4 - 1 ∧
      q ^ (2 * 1) - 1 = q ^ 2 - 1 := by refine ⟨?_, ?_, ?_⟩ <;> ring
  rw [e0, e1, e2, d.1, d.2.1, d.2.2]
  refine IsUnit.mul ?_ ?_
  · exact (h6.mul hu).mul ((((hq.pow 2).mul h4).mul hu).mul (((hq.pow 4).mul h2).mul hu))
  · exact (h6.mul (h4.mul h2)).ringInverse

/-- The colour singlet survives: its weight at the colour point is nonzero in any nontrivial ring,
under the same unit hypotheses. -/
theorem ocneanuWeight_colourPoint_oneCubed_ne_zero [Nontrivial R] (q : R) (hq : IsUnit q)
    (hS : IsUnit (levelBracket 3 (q ^ 2))) (h2 : IsUnit (q ^ 2 - 1))
    (h4 : IsUnit (q ^ 4 - 1)) (h6 : IsUnit (q ^ 6 - 1)) :
    ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) ≠ 0 :=
  (ocneanuWeight_colourPoint_oneCubed_isUnit q hq hS h2 h4 h6).ne_zero

/-- **Every item of the page on the colour point.** Let `z N = Q ^ N / (q [N])` with `Q = q ^ 2` and
`q, [N]` units. (1) A diagram with four or more rows has weight zero at `z 3`. (2) If `q² − 1`,
`q⁴ − 1` and `q⁶ − 1` are units, the weight of `(1,1,1)` at `z 3` is a unit, and nonzero in a
nonzero ring. The family: `z (N + 1) = q ^ (2 N + 1) / [N + 1]`, with `z 2 = q ^ 3 / (q² + 1)` and
`z 3 = q ^ 5 / (1 + q² + q⁴)`; at every level the weight at `z N` is the product in hook-content form;
and a diagram with more than `N` rows has weight zero at `z N`. -/
theorem colour_point_every_item (q : R) (hq : IsUnit q) :
    (IsUnit (1 + q ^ 2 + (q ^ 2) ^ 2) →
      wenzlZR q 3 = q ^ 5 * Ring.inverse (1 + q ^ 2 + q ^ 4) ∧
      (∀ mu : YoungDiagram, 4 ≤ mu.colLen 0 → ocneanuWeight q (wenzlZR q 3) mu = 0) ∧
      (IsUnit (q ^ 2 - 1) → IsUnit (q ^ 4 - 1) → IsUnit (q ^ 6 - 1) →
        IsUnit (ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide))) ∧
        ((1 : R) ≠ 0 →
          ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) ≠ 0))) ∧
    wenzlZR q 2 = q ^ 3 * Ring.inverse (q ^ 2 + 1) ∧
    (∀ N, wenzlZR q (N + 1) = q ^ (2 * N + 1) * Ring.inverse (levelBracket (N + 1) (q ^ 2))) ∧
    ∀ N, IsUnit (levelBracket N (q ^ 2)) → ∀ mu : YoungDiagram,
      ocneanuWeight q (wenzlZR q N) mu
        = (q ^ 2) ^ (∑ x ∈ mu.cells, x.1) *
          (∏ x ∈ mu.cells, (1 - QOU.QInteger.ringZpow (q ^ 2) ((N : ℤ) + ((x.2 : ℤ) - x.1))) *
            Ring.inverse (1 - (q ^ 2) ^ hook mu x)) *
          Ring.inverse (levelBracket N (q ^ 2) ^ mu.cells.card) ∧
      (N < mu.colLen 0 → ocneanuWeight q (wenzlZR q N) mu = 0) := by
  have key : ∀ N, IsUnit (levelBracket N (q ^ 2)) → ∀ mu : YoungDiagram, N < mu.colLen 0 →
      ocneanuWeight q (wenzlZR q N) mu = 0 := by
    intro N hN mu h
    have hmem : (N, 0) ∈ mu.cells := by
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen]; exact h
    have e := ocneanuNumFactor_wenzlZR q hq hN N 0
    rw [add_zero, sub_self, zero_mul] at e
    rw [ocneanuWeight, Finset.prod_eq_zero hmem e, zero_mul]
  refine ⟨fun hS => ?_, ?_, wenzlZR_succ q hq, fun N hN mu => ⟨?_, key N hN mu⟩⟩
  · have hS' : IsUnit (levelBracket 3 (q ^ 2)) := by rw [levelBracket_three]; exact hS
    refine ⟨?_, fun mu h => key 3 hS' mu h, fun h2 h4 h6 => ⟨?_, fun h1 => ?_⟩⟩
    · rw [wenzlZR_succ q hq 2, levelBracket_three, ← pow_mul]
    · exact ocneanuWeight_colourPoint_oneCubed_isUnit q hq hS' h2 h4 h6
    · haveI : Nontrivial R := ⟨1, 0, h1⟩
      exact ocneanuWeight_colourPoint_oneCubed_ne_zero q hq hS' h2 h4 h6
  · rw [wenzlZR_succ q hq 1, levelBracket_two, add_comm (1 : R)]
  · rw [ocneanuWeight_wenzlZR q hq hN]; rfl

end QOU.SchurWeyl
