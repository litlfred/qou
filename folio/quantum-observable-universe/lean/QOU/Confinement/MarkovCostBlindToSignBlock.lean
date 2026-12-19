import Mathlib.Algebra.Algebra.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import QOU.Confinement.operator_selection_lp

/-!
# QOU.Confinement.MarkovCostBlindToSignBlock

**No Markov-trace cost breaks the confinement-LP degeneracy, with or
without a braid inserted.** Bean `qou-ndsa`, closed as a proved
negative on the owner's card of 2026-12-19.

## The setting

The confinement LP (`QOU.ParticleInteractions.operator_selection_lp`)
minimises `Σⱼ tⱼxⱼ` over the normal-form basis `b₀,…,b_{d-1}` of a
Hecke algebra `A`, with a Frobenius Gram `G`. Its dual variable `y₀`
is forced to `0` as soon as some radical direction `v` (`Gv = 0`,
`Σⱼvⱼ ≠ 0`) is also orthogonal to the cost, `Σⱼ tⱼvⱼ = 0`
(`y_0_eq_zero_of_cost_perp_radical`).

Three ways of letting the knot's braid reach the program were already
closed in that file and in bean `qou-ndsa`: a demand profile, a Gram
built from the braid word, and a dense PSD lift. The one axis the bean
left open was the **cost**: replace `tⱼ = tr(bⱼ)` by a braid-inserted
cost `tⱼ = tr(w·bⱼ)` (or `tr(bⱼ·w)`) for the knot's braid `w`.

## What is proved here

Let `V = Σⱼ vⱼ·bⱼ` be the element of `A` whose coordinates are the
radical direction. Suppose there is an `R`-submodule `S` of `A` on which
the trace functional vanishes and which absorbs `V` under
multiplication by any element on the left (resp. right). Then for
**every** `w : A` the braid-inserted cost is orthogonal to `v`
(`braidCost_left_perp`, `braidCost_right_perp`), and hence `y₀ = 0` for
every such cost (`y_0_eq_zero_of_braidCost_left`,
`y_0_eq_zero_of_braidCost_right`). The braid `w` is arbitrary: no
choice of knot escapes.

## How the hypotheses are met in `H₃(q)` under convention D

This file is stated over a general algebra; it does not build `H₃`.
The instance is as follows, and is recorded here as the reading, not
as a Lean theorem of this file:

* `v ∼ (−1/q)^{len(wᵢ)}` spans the q-antisymmetriser, the sign block
  `(1³)` of `H₃(q)`, which is a two-sided ideal; take `S` to be that
  block. It absorbs `V` on both sides.
* The Markov trace at convention D, `z = q³/(q²+1)`, gives the
  three-row block weight `0`
  (`QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows`), so
  it vanishes on `S`.
* The exact table of `computations/confinement_lp_braid_gram_probe.py`
  (nine braid words, `G^w v = 0` including row 0) is a numerical
  instance.

**All strands.** Nothing above depends on `n = 3`. The theorems take
an arbitrary algebra `A` and an arbitrary element `w`, so they apply to
`Hₙ(q)` for every number of strands `n` and to every braid word in
`Bₙ`. For `Hₙ(q)` take `S` to be the sum of the Wedderburn blocks of
the partitions with three or more rows. It is a two-sided ideal, and
the convention-D Markov trace vanishes on it for every `n`
(`ocneanuWeight_conventionD_eq_zero_of_three_rows` is stated for
general `n`). The two-row weights are nonzero
(`HeckeTemperleyLieb/OcneanuWeightTwoRowPositive.lean`), so the trace
form's radical lies in `S`. Hence any radical direction `v` has
`V ∈ S`, both absorption hypotheses hold, and `y₀ = 0` for every braid
on every number of strands. At `n = 3`, `S` is the sign block above.

Consequence: to break the degeneracy a cost must leave the convention-D
Markov trace (outside the D7 ruling) or be non-linear. A linear
Markov-trace cost, with any braid inserted on either side, cannot
make the LP's dual variable respond to the knot.

Ring-first: `R` is any commutative ring without zero divisors; no
order and no reals.
-/

namespace QOU.Confinement.MarkovCostBlindToSignBlock

open QOU.ParticleInteractions

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {d : ℕ}

/-- The element of `A` whose coordinates in the basis `b` are `v`. -/
def combo (b : Fin d → A) (v : Fin d → R) : A :=
  Finset.univ.sum fun j => v j • b j

/-- Braid-inserted cost, braid on the left: `tⱼ = tr(w·bⱼ)`. -/
def braidCostLeft (tr : A →ₗ[R] R) (w : A) (b : Fin d → A) : Fin d → R :=
  fun j => tr (w * b j)

/-- Braid-inserted cost, braid on the right: `tⱼ = tr(bⱼ·w)`. -/
def braidCostRight (tr : A →ₗ[R] R) (w : A) (b : Fin d → A) : Fin d → R :=
  fun j => tr (b j * w)

/-- Pairing a braid-inserted cost with `v` is the trace of `w·V`. -/
theorem braidCostLeft_pairing (tr : A →ₗ[R] R) (w : A) (b : Fin d → A)
    (v : Fin d → R) :
    (Finset.univ.sum fun j => braidCostLeft tr w b j * v j)
      = tr (w * combo b v) := by
  unfold braidCostLeft combo
  rw [Finset.mul_sum, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Algebra.mul_smul_comm, map_smul, smul_eq_mul, mul_comm]

/-- Pairing a right-inserted cost with `v` is the trace of `V·w`. -/
theorem braidCostRight_pairing (tr : A →ₗ[R] R) (w : A) (b : Fin d → A)
    (v : Fin d → R) :
    (Finset.univ.sum fun j => braidCostRight tr w b j * v j)
      = tr (combo b v * w) := by
  unfold braidCostRight combo
  rw [Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Algebra.smul_mul_assoc, map_smul, smul_eq_mul, mul_comm]

/-- **Every left-inserted cost is orthogonal to the radical direction**,
whatever the braid `w`, provided the trace vanishes on a submodule `S`
absorbing `V` on the left. -/
theorem braidCost_left_perp (tr : A →ₗ[R] R) (S : Submodule R A)
    (hS : ∀ x ∈ S, tr x = 0) (b : Fin d → A) (v : Fin d → R)
    (habs : ∀ a : A, a * combo b v ∈ S) (w : A) :
    (Finset.univ.sum fun j => braidCostLeft tr w b j * v j) = 0 := by
  rw [braidCostLeft_pairing]
  exact hS _ (habs w)

/-- **Every right-inserted cost is orthogonal to the radical direction.** -/
theorem braidCost_right_perp (tr : A →ₗ[R] R) (S : Submodule R A)
    (hS : ∀ x ∈ S, tr x = 0) (b : Fin d → A) (v : Fin d → R)
    (habs : ∀ a : A, combo b v * a ∈ S) (w : A) :
    (Finset.univ.sum fun j => braidCostRight tr w b j * v j) = 0 := by
  rw [braidCostRight_pairing]
  exact hS _ (habs w)

/-- **No knot escapes (braid on the left).** For every braid `w`, the LP
whose cost is `tⱼ = tr(w·bⱼ)` has its dual variable forced to `0`. -/
theorem y_0_eq_zero_of_braidCost_left [NoZeroDivisors R]
    (tr : A →ₗ[R] R) (S : Submodule R A) (hS : ∀ x ∈ S, tr x = 0)
    (b : Fin d → A) (v : Fin d → R) (habs : ∀ a : A, a * combo b v ∈ S)
    {G : Fin d → Fin d → R} {y_0 : R} {s : Fin d → R}
    (hv : ∀ i, (Finset.univ.sum fun j => G i j * v j) = 0)
    (hone : (Finset.univ.sum fun j => v j) ≠ 0) (w : A)
    (dual : ∀ j, braidCostLeft tr w b j
      = y_0 + Finset.univ.sum (fun i => s i * G i j)) :
    y_0 = 0 :=
  y_0_eq_zero_of_cost_perp_radical (R := R) hv
    (braidCost_left_perp tr S hS b v habs w) hone dual

/-- **No knot escapes (braid on the right).** -/
theorem y_0_eq_zero_of_braidCost_right [NoZeroDivisors R]
    (tr : A →ₗ[R] R) (S : Submodule R A) (hS : ∀ x ∈ S, tr x = 0)
    (b : Fin d → A) (v : Fin d → R) (habs : ∀ a : A, combo b v * a ∈ S)
    {G : Fin d → Fin d → R} {y_0 : R} {s : Fin d → R}
    (hv : ∀ i, (Finset.univ.sum fun j => G i j * v j) = 0)
    (hone : (Finset.univ.sum fun j => v j) ≠ 0) (w : A)
    (dual : ∀ j, braidCostRight tr w b j
      = y_0 + Finset.univ.sum (fun i => s i * G i j)) :
    y_0 = 0 :=
  y_0_eq_zero_of_cost_perp_radical (R := R) hv
    (braidCost_right_perp tr S hS b v habs w) hone dual

end QOU.Confinement.MarkovCostBlindToSignBlock
