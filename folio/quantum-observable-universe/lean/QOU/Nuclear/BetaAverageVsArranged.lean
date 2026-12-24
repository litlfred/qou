/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# β step from the averaged placement, binding from the arranged one

Issue 12862; preregistration
`computations/probes/beta_average_vs_arranged/PREREGISTRATION.md`. Four elementary statements
that fix what the β⁻ step can and cannot see. No measured value and no real number enters; the
statements are over an additive group, a commutative ring or a linearly ordered field.

Write `δ f z = f (z + 1) − f z` for the isobaric step (the strong change of one n → p
conversion at fixed A, indexed by the proton number).

## Proved

* `isobar_step_eq_iff_diff_const` (L1): two strong counts give the same β⁻ step at every
  proton number iff their difference is constant along the isobar. So the step cannot tell
  two placements apart exactly when they differ by an isobar constant.
* `hybrid_step` and `hybrid_center` (L2): the count `H z = G z0 + V z − V z0` (isoscalar value
  of `G` at the symmetric point, isovector part of `V`) has the step of `V` and the value of `G`
  at `z0`.
* `complete_graph_casimir` (L3): `(Z + N)(Z + N + 2) − (N − Z)(N − Z + 2) = 4 (Z N + Z)`. With
  `T = (N − Z)/2` this is `A(A + 2)/4 − T(T + 1) = Z N + Z`: on the complete graph the
  isospin-invariant pair lift at `T = |T_z|` (`Z ≤ N`) exceeds the classical unlike-pair count
  `Z N` by `min(Z, N)`, a Wigner-type cusp.
* `sudden_step_le` (L4): if the daughter's arranged count `M` bounds every daughter labelling,
  any weighted average of single-flip (sudden) daughter counts is at most `M`; the sudden step
  never exceeds the arranged step.
-/

namespace QOU.Nuclear.BetaAverageVsArranged

/-- The isobaric step of a count indexed by proton number. -/
def step {M : Type*} [AddCommGroup M] (f : ℤ → M) (z : ℤ) : M := f (z + 1) - f z

/-- **L1.** Equal β⁻ steps everywhere iff the difference is constant along the isobar. -/
theorem isobar_step_eq_iff_diff_const {M : Type*} [AddCommGroup M] (f g : ℤ → M) :
    (∀ z, step f z = step g z) ↔ ∃ c : M, ∀ z, f z - g z = c := by
  constructor
  · intro h
    refine ⟨f 0 - g 0, fun z => ?_⟩
    have key : ∀ z, f (z + 1) - g (z + 1) = f z - g z := by
      intro z
      have := h z
      unfold step at this
      rw [sub_eq_sub_iff_sub_eq_sub] at this
      exact this
    induction z using Int.induction_on with
    | zero => rfl
    | succ n ih => rw [key n, ih]
    | pred n ih =>
      have := key (-(n : ℤ) - 1)
      rw [show -(n : ℤ) - 1 + 1 = -(n : ℤ) by ring] at this
      rw [← this, ih]
  · rintro ⟨c, hc⟩ z
    unfold step
    have h1 := hc (z + 1)
    have h0 := hc z
    rw [sub_eq_sub_iff_sub_eq_sub]
    rw [h1, h0]

/-- The hybrid count: isoscalar value of `G` at `z0`, isovector part of `V`. -/
def hybrid {M : Type*} [AddCommGroup M] (G V : ℤ → M) (z0 : ℤ) (z : ℤ) : M :=
  G z0 + (V z - V z0)

/-- **L2a.** The hybrid has the step of `V` at every proton number. -/
theorem hybrid_step {M : Type*} [AddCommGroup M] (G V : ℤ → M) (z0 z : ℤ) :
    step (hybrid G V z0) z = step V z := by
  unfold step hybrid
  abel

/-- **L2b.** The hybrid equals `G` at the symmetric point. -/
theorem hybrid_center {M : Type*} [AddCommGroup M] (G V : ℤ → M) (z0 : ℤ) :
    hybrid G V z0 z0 = G z0 := by
  unfold hybrid
  simp

/-- **L3.** Complete-graph Casimir identity, four times
`A(A + 2)/4 − T(T + 1) = Z N + Z` with `A = Z + N`, `2T = N − Z`. -/
theorem complete_graph_casimir {R : Type*} [CommRing R] (Z N : R) :
    (Z + N) * (Z + N + 2) - (N - Z) * (N - Z + 2) = 4 * (Z * N + Z) := by
  ring

/-- **L4.** Variational (sudden) bound: a weighted average of values each at most `M`, with
nonnegative weights summing to one, is at most `M`. -/
theorem sudden_step_le {ι K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (s : Finset ι) (w x : ι → K) (M : K)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1) (hx : ∀ i ∈ s, x i ≤ M) :
    ∑ i ∈ s, w i * x i ≤ M := by
  calc ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * M :=
        Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hx i hi) (hw i hi)
    _ = M := by rw [← Finset.sum_mul, hsum, one_mul]

end QOU.Nuclear.BetaAverageVsArranged
