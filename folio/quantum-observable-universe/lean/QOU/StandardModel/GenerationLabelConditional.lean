import Mathlib.Tactic
import Mathlib.Algebra.Ring.Defs
import QOU.StandardModel.BringPrymRiemannRochGenerations

/-!
# Generation label on the SU(2) x Bring pair: conditional reduction

Companion to `docs/audits/2026-12-05-generation-label-on-su2-bring-pair.md`.
Nothing here derives the Prym class `L`; the S4 sign-invariance of `L` is a
HYPOTHESIS predicate with no instance.

1. `A5` arithmetic: class sizes and the character of `Λ²V` force `3 ⊕ 3'`.
2. `Z3` regular-representation identity over any commutative ring.
3. Conditional reduction: S4-sign-invariant nonzero classes lie on the A4 line.
-/

namespace QOU.StandardModel.GenerationLabelConditional

open QOU.StandardModel.BringPrymRiemannRochGenerations

/-- A5 class sizes (1, (12)(34), 3-cycles, two 5-cycle classes). -/
def a5Sizes : Fin 5 → ℤ := ![1, 15, 20, 12, 12]
/-- Character of `V` (the 4-dim standard rep) on A5 classes. -/
def chiV : Fin 5 → ℤ := ![4, 0, 1, -1, -1]
/-- Character of `Λ²V`, `(χ(g)² − χ(g²))/2`, tabulated on the classes. -/
def chiL2 : Fin 5 → ℤ := ![6, -2, 0, 1, 1]

theorem a5_order : ∑ i, a5Sizes i = 60 := by decide

theorem chiL2_norm : ∑ i, a5Sizes i * chiL2 i * chiL2 i = 120 := by decide

/-- `⟨Λ²V, Λ²V⟩ = 2`: two distinct irreducible summands (inner product 120/60). -/
theorem chiL2_two_summands : (∑ i, a5Sizes i * chiL2 i * chiL2 i) = 2 * 60 := by decide

/-- Over a commutative ring, if `x³ = 1` then `x² + 1 + x⁻²`-pattern
(`x²`, `1`, `x⁴ = x`) equals the regular character `1 + x + x²`. -/
theorem z3_regular_character {R : Type*} [CommRing R] (x : R) (hx : x ^ 3 = 1) :
    x ^ 2 + 1 + x ^ 4 = 1 + x + x ^ 2 := by
  have : x ^ 4 = x := by
    calc x ^ 4 = x ^ 3 * x := by ring
      _ = x := by rw [hx, one_mul]
  rw [this]; ring

/-- HYPOTHESIS (no instance; recorded as premise, not derived): the class `v` of
`Pic⁰[3]` is S4-invariant up to sign. -/
def S4SignInvariant (v : BringStdF3) : Prop :=
  ∀ σ : Equiv.Perm (Fin 5), σ 4 = 4 → permActAltF3 σ v = permSignZMod3 σ • v

/-- Conditional reduction: S4-sign-invariance is exactly lying on the A4 line. -/
theorem s4SignInvariant_iff (v : BringStdF3) :
    S4SignInvariant v ↔ ∃ a : ZMod 3, v.1 = ![a, a, a, a, 2 * a] :=
  (bringAltF3_stabilizer_subspaces.2.1) v

/-- Under the hypothesis, a nonzero class is `(a,a,a,a,2a)` with `a ≠ 0` (the A4 line
minus zero: two classes, `±` each other). -/
theorem s4SignInvariant_nonzero_coeff (v : BringStdF3) (hv : v ≠ 0)
    (h : S4SignInvariant v) :
    ∃ a : ZMod 3, a ≠ 0 ∧ v.1 = ![a, a, a, a, 2 * a] := by
  obtain ⟨a, ha⟩ := (s4SignInvariant_iff v).1 h
  refine ⟨a, ?_, ha⟩
  rintro rfl
  apply hv
  apply Subtype.ext
  rw [ha]
  funext i
  fin_cases i <;> simp

end QOU.StandardModel.GenerationLabelConditional
