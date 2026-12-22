import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorizationStatementSatisfiableForExp
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 10 of 11: `hadamard_factorization_needs_nonneg_order`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamard_factorization_needs_nonneg_order
-/

namespace HadamardFactorization

open scoped BigOperators

/-- **The `0 ≤ ρ` hypothesis of `hadamard_factorization` is necessary** — without
    it the statement is FALSE (machine-proved, no `sorry`).

    `IsEntireOfOrderLE f ρ` is satisfiable at negative `ρ`: for `ρ < 0` the
    exponent `‖z‖^ρ` is bounded above on `‖z‖ ≥ 1` and Mathlib's `rpow` sends
    `0 ^ ρ` to `0`, so the constant function `1` satisfies it with `A = C = 1`.
    But the conclusion demands `(p : ℝ) ≤ ρ` for a natural number `p`, and
    `(p : ℝ) ≥ 0 > ρ`. So the existential cannot be met.

    Classically the order of a nonzero entire function is `≥ 0` by construction,
    which is why the hypothesis is invisible in the textbooks; here the predicate
    takes `ρ` as an input, so it has to be said. Same for `(g.natDegree : ℝ) ≤ ρ`.
    Axioms `[propext, Classical.choice, Quot.sound]`. -/
theorem hadamard_factorization_needs_nonneg_order :
    ¬ ∀ (f : ℂ → ℂ) (ρ : ℝ), IsEntireOfOrderLE f ρ → f 0 ≠ 0 →
        ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
          (p : ℝ) ≤ ρ ∧
          (g.natDegree : ℝ) ≤ ρ ∧
          (∀ i, a i ≠ 0) ∧
          (∀ i, f (a i) = 0) ∧
          (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
                f z = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i)) := by
  intro h
  have hone : IsEntireOfOrderLE (fun _ => (1 : ℂ)) (-1) := by
    refine ⟨differentiable_const 1, 1, 1, one_pos, fun z => ?_⟩
    have hnn : (0 : ℝ) ≤ ‖z‖ ^ (-1 : ℝ) := Real.rpow_nonneg (norm_nonneg z) _
    have h0 : Real.exp 0 ≤ Real.exp (1 * ‖z‖ ^ (-1 : ℝ)) :=
      Real.exp_le_exp.mpr (by linarith)
    simpa using h0
  obtain ⟨p, -, -, -, -, hp, -⟩ := h _ (-1) hone (by norm_num)
  have : (0 : ℝ) ≤ (p : ℝ) := Nat.cast_nonneg p
  linarith

/-- **Hadamard factorization theorem** (the stated-open core, PI-5). An entire
    function `f` of finite order `ρ` with `f(0) ≠ 0` factors as
    `f(z) = exp(g(z)) · ∏ₙ Eₚ(z/aₙ)`, where `(aₙ)` enumerates the zeros of `f`
    (with multiplicity), the genus `p ≤ ρ`, and `g` is a polynomial of degree
    `≤ ρ`. The canonical product converges. This is the theorem that pins the
    minimal Faddeev solution `phiBProd` among all `phiBProd·(elliptic)` multiples
    (epic qou-lbth). Mathlib v4.24.0 lacks it; the proof needs Jensen's formula,
    zero-counting, and the Weierstrass/Borel–Carathéodory growth machinery.

    NOTE (honest, non-vacuous): the product equation `f z = exp(g z)·∏ₙ Eₚ(z/aₙ)`
    already forces each `aₙ` to be a zero of `f` (via `weierstrassFactor_eq_zero_iff`)
    and forces completeness of the zero enumeration (no other zeros on either
    side), so the theorem is stated in full strength, not weakened.

    NOTE (`0 ≤ ρ`): `IsEntireOfOrderLE` takes `ρ` as an input and is satisfiable
    at negative `ρ` (the constant `1`), where `(p : ℝ) ≤ ρ` is unsatisfiable for
    `p : ℕ`.  Without the hypothesis the statement is false —
    `hadamard_factorization_needs_nonneg_order` proves it.  The classical theorem
    hides this because the order of a nonzero entire function is `≥ 0` by
    construction. -/
class HasHadamardFactorization where
  factorization : ∀ {f : ℂ → ℂ} {ρ : ℝ},
    IsEntireOfOrderLE f ρ → f 0 ≠ 0 → 0 ≤ ρ →
    ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
      (p : ℝ) ≤ ρ ∧
      (g.natDegree : ℝ) ≤ ρ ∧
      (∀ i, a i ≠ 0) ∧
      (∀ i, f (a i) = 0) ∧
      (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
            f z = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i))

end HadamardFactorization
