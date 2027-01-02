/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CycleCountSwap
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic.Ring

/-!
# The second-order shadow of the γγ bonds vanishes for every nucleus

A nucleus of `A` nucleons has strands labelled by nucleons, `f : S → N`. At `q = 1` a word made of
one word per nucleon is a permutation `Y` of the strands that keeps every label, and a γγ bond
becomes a three-cycle `c` whose strands do not all belong to one nucleon. Expanding the trace
difference `tr(Y) - tr(Y ∏ V(2)³)` in `q = 1 + ε`, first-order terms cancel and the coefficient of
`ε²` is `4 Σ_b (tr₁(Y c_b⁻¹) - tr₁(Y c_b))`, where `tr₁` depends only on the number of cycles
(`GammaGammaBondTraceDifference` for one bond; the sum over bonds is the derivation in
`computations/probes/qqm4_gg_c2/results-all-A.md`).

`QOU.MassTheory.GammaGammaSplitWordShadow` checks by enumeration that this vanishes for two
nucleons. Here it is proved for any number of nucleons, of any size.

* `numCycles_mul_threeCycle`: if the strands of `c` do not all carry one label, `Y c` and `Y c⁻¹`
  have equally many cycles.
* `shadow_sum_eq_zero`: so the sum over any set of bonds is zero, for every trace that depends only
  on the number of cycles.

The reason is short. Let `d` be a strand of `c` whose label differs from the labels of the other two,
`a` and `b`. Then `c = (a b)(b d)` and `c⁻¹ = (a b)(a d)`. The permutation `Y (a b)` never moves a
strand with the label of `d` out of that label, so `d` shares a cycle with neither `a` nor `b`.
Multiplying by `(b d)` or by `(a d)` then joins two cycles, and lowers the count by one, either way.

That the Markov trace at `q = 1` is such a function of the cycle count is cited (Jones 1987), not
proved here. No measured value enters.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.MassTheory.GammaGammaBondShadowAllNuclei

open Equiv CombinatorialMapEuler

variable {S N : Type*} [Fintype S] [DecidableEq S]

omit [Fintype S] [DecidableEq S] in
/-- A permutation that preserves a predicate has no cycle through both sides of it. -/
theorem not_sameCycle_of_invariant {π : Perm S} {P : S → Prop} (hP : ∀ x, P (π x) ↔ P x)
    {x y : S} (hx : ¬ P x) (hy : P y) : ¬ π.SameCycle x y := by
  rintro ⟨i, hi⟩
  have hinv : ∀ z, P (π⁻¹ z) ↔ P z := fun z => by
    rw [← hP (π⁻¹ z), Perm.inv_def, Equiv.apply_symm_apply]
  have hpow : ∀ (n : ℕ) z, P ((π ^ n) z) ↔ P z := by
    intro n
    induction n with
    | zero => intro z; rfl
    | succ n ih => intro z; rw [pow_succ', Perm.mul_apply, hP, ih]
  have hpow' : ∀ (n : ℕ) z, P (((π⁻¹) ^ n) z) ↔ P z := by
    intro n
    induction n with
    | zero => intro z; rfl
    | succ n ih => intro z; rw [pow_succ', Perm.mul_apply, hinv, ih]
  refine hx ?_
  rcases i with n | n
  · rw [Int.ofNat_eq_coe, zpow_natCast] at hi
    exact (hpow n x).mp (hi ▸ hy)
  · rw [zpow_negSucc, ← inv_pow] at hi
    exact (hpow' (n + 1) x).mp (hi ▸ hy)

/-- The case where the label of `d` differs from the labels of `a` and `b`. -/
theorem numCycles_mul_of_label_ne {Y : Perm S} {f : S → N} (hY : ∀ x, f (Y x) = f x)
    {a b d : S} (ha : f a ≠ f d) (hb : f b ≠ f d) :
    numCycles (Y * (swap a b * swap b d)) = numCycles (Y * (swap a b * swap a d)) := by
  have hP : ∀ x, f ((Y * swap a b) x) = f d ↔ f x = f d := by
    intro x
    rw [Perm.mul_apply, hY, swap_apply_def]
    split_ifs with h1 h2
    · subst h1; exact iff_of_false hb ha
    · subst h2; exact iff_of_false ha hb
    · rfl
  have h1 := CycleCountSwap.numCycles_mul_swap_of_not_sameCycle (Y * swap a b)
    (not_sameCycle_of_invariant (P := fun x => f x = f d) hP hb rfl)
  have h2 := CycleCountSwap.numCycles_mul_swap_of_not_sameCycle (Y * swap a b)
    (not_sameCycle_of_invariant (P := fun x => f x = f d) hP ha rfl)
  rw [← mul_assoc, ← mul_assoc]
  omega

/-- The three-cycle `a ↦ b ↦ d ↦ a`. -/
def threeCycle (a b d : S) : Perm S := swap a b * swap b d

omit [Fintype S] in
theorem threeCycle_rotate {a b d : S} (hab : a ≠ b) (hbd : b ≠ d) (had : a ≠ d) :
    threeCycle a b d = threeCycle b d a := by
  ext x
  simp only [threeCycle, Perm.mul_apply, swap_apply_def]
  split_ifs <;> simp_all

omit [Fintype S] in
theorem threeCycle_inv {a b d : S} (hab : a ≠ b) (hbd : b ≠ d) (had : a ≠ d) :
    (threeCycle a b d)⁻¹ = swap a b * swap a d := by
  rw [threeCycle, mul_inv_rev, swap_inv, swap_inv]
  ext x
  simp only [Perm.mul_apply, swap_apply_def]
  split_ifs <;> simp_all

/-- **Cycle-count symmetry.** If `Y` keeps every label and the strands of a three-cycle `c` do not
all carry one label, then `Y c` and `Y c⁻¹` have the same number of cycles. -/
theorem numCycles_mul_threeCycle {Y : Perm S} {f : S → N} (hY : ∀ x, f (Y x) = f x)
    {a b d : S} (hab : a ≠ b) (hbd : b ≠ d) (had : a ≠ d) (hf : ¬ (f a = f b ∧ f b = f d)) :
    numCycles (Y * threeCycle a b d) = numCycles (Y * (threeCycle a b d)⁻¹) := by
  by_cases h1 : f a = f d
  · have hba : f b ≠ f a := fun h => hf ⟨h.symm, h.trans h1⟩
    rw [threeCycle_rotate hab hbd had, threeCycle_rotate hbd had.symm hab.symm,
      threeCycle_inv had.symm hab hbd.symm]
    exact numCycles_mul_of_label_ne hY (fun h => hba (h1.trans h).symm) hba.symm
  · by_cases h2 : f b = f d
    · rw [threeCycle_rotate hab hbd had, threeCycle_inv hbd had.symm hab.symm]
      exact numCycles_mul_of_label_ne hY (fun h => h1 (h.symm.trans h2)) (Ne.symm h1)
    · rw [threeCycle_inv hab hbd had]
      exact numCycles_mul_of_label_ne hY h1 h2

/-- A γγ bond at `q = 1`: three distinct strands that do not all belong to one nucleon. -/
structure Bond (f : S → N) where
  a : S
  b : S
  d : S
  hab : a ≠ b
  hbd : b ≠ d
  had : a ≠ d
  joins : ¬ (f a = f b ∧ f b = f d)

/-- The three-cycle of a bond. -/
def Bond.cycle {f : S → N} (β : Bond f) : Perm S := threeCycle β.a β.b β.d

/-- **The second-order shadow vanishes for every nucleus.** For any function `t` of the cycle count
(at `q = 1` the Markov trace is `z ^ (n - #cycles)`), any family of nucleon words `Y` and any finite
set of bonds, `4 Σ_b (t (Y c_b⁻¹) - t (Y c_b)) = 0`. -/
theorem shadow_sum_eq_zero {R : Type*} [CommRing R] {Y : Perm S} {f : S → N}
    (hY : ∀ x, f (Y x) = f x) (t : ℕ → R) {ι : Type*} (B : Finset ι) (β : ι → Bond f) :
    4 * ∑ i ∈ B, (t (numCycles (Y * (β i).cycle⁻¹)) - t (numCycles (Y * (β i).cycle))) = 0 := by
  rw [Finset.sum_eq_zero, mul_zero]
  intro i _
  rw [Bond.cycle, numCycles_mul_threeCycle hY (β i).hab (β i).hbd (β i).had (β i).joins, sub_self]

/-- The label hypothesis is needed: on three strands of one nucleon the two counts are `3` and `1`. -/
theorem numCycles_one_nucleon :
    numCycles ((threeCycle (0 : Fin 3) 1 2)⁻¹ * threeCycle 0 1 2) = 3
      ∧ numCycles ((threeCycle (0 : Fin 3) 1 2)⁻¹ * (threeCycle 0 1 2)⁻¹) = 1 := by
  decide

end QOU.MassTheory.GammaGammaBondShadowAllNuclei
