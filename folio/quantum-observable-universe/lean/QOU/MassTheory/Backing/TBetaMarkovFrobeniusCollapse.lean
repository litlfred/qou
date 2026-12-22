import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Partial backing for `prop:t-beta-markov-frobenius-collapse`

For a unital `R`-algebra `H` with an `R`-linear trace `τ` (`τ 1 = 1`) and an
`R`-linear anti-involution `†` (`1† = 1`, `τ(X†) = τ X`), the twisted form
`‖X‖² = τ(X X†)` satisfies, for `τ X = S`,
`‖X‖² = ‖X − S·1‖² + S²`. Under positivity of the twisted form (the cited
seminormal-form input `τ(Y Y†) = Σ_λ y_λ ‖Y_λ‖²_F ≥ 0`):

* every feasible `X` has `‖X‖² ≥ S²`, attained at `X = S·1`;
* `‖X‖² = S²` iff `X − S·1` lies in the null cone `{Y | τ(Y Y†) = 0}` of the
  form (uniqueness only up to that null cone; no non-degeneracy assumed).

The hypotheses hold at `z = q³/(q²+1)` over an ordered field for `q > 1`:
`QOU.SchurWeyl.SeminormalRep.wtrace_dag` and `wtrace_mul_dag_nonneg`
(`BraidKnotOctonion/WtraceTwistedPositivity.lean`), and the null cone there is
the set of elements acting by zero on every block of a shape with at most two rows
(`wtrace_mul_dag_eq_zero_iff`; the whole collapse at that `z` is
`t_beta_collapse_conventionD`, bean qou-ifuw).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/t-beta-markov-frobenius-collapse.md
-/

namespace QOU.MassTheory.Backing.TBetaMarkovFrobeniusCollapse

/-- Completing the square, over any commutative ring. -/
theorem completing_the_square {R H : Type*} [CommRing R] [Ring H] [Algebra R H]
    (τ : H →ₗ[R] R) (dag : H →ₗ[R] H)
    (hτ1 : τ 1 = 1) (hdag1 : dag 1 = 1) (hτdag : ∀ X, τ (dag X) = τ X)
    (X : H) (S : R) (hX : τ X = S) :
    τ (X * dag X) = τ ((X - S • 1) * dag (X - S • 1)) + S * S := by
  have hd : dag (X - S • (1 : H)) = dag X - S • 1 := by
    rw [map_sub, map_smul, hdag1]
  rw [hd]
  have hexp : (X - S • (1 : H)) * (dag X - S • 1)
      = X * dag X - S • X - S • dag X + (S * S) • 1 := by
    simp only [sub_mul, mul_sub, mul_smul_comm, smul_mul_assoc, one_mul, mul_one, smul_smul,
      smul_sub]
    abel
  rw [hexp, map_add, map_sub, map_sub, map_smul, map_smul, map_smul, hτdag, hτ1, hX]
  simp only [smul_eq_mul, mul_one]
  ring

/-- **Min-norm collapse, up to the null cone.** -/
theorem t_beta_collapse_mod_radical {R H : Type*} [CommRing R] [PartialOrder R]
    [IsOrderedRing R] [Ring H] [Algebra R H]
    (τ : H →ₗ[R] R) (dag : H →ₗ[R] H)
    (hτ1 : τ 1 = 1) (hdag1 : dag 1 = 1) (hτdag : ∀ X, τ (dag X) = τ X)
    (hpos : ∀ Y, 0 ≤ τ (Y * dag Y)) (S : R) :
    τ (S • (1 : H)) = S ∧ τ (S • (1 : H) * dag (S • 1)) = S * S ∧
      (∀ X : H, τ X = S → S * S ≤ τ (X * dag X)) ∧
      (∀ X : H, τ X = S →
        (τ (X * dag X) = S * S ↔ τ ((X - S • 1) * dag (X - S • 1)) = 0)) := by
  have h1 : τ (S • (1 : H)) = S := by rw [map_smul, hτ1, smul_eq_mul, mul_one]
  refine ⟨h1, ?_, fun X hX => ?_, fun X hX => ?_⟩
  · rw [completing_the_square τ dag hτ1 hdag1 hτdag _ S h1, sub_self, zero_mul, map_zero,
      zero_add]
  · rw [completing_the_square τ dag hτ1 hdag1 hτdag X S hX]
    exact le_add_of_nonneg_left (hpos _)
  · rw [completing_the_square τ dag hτ1 hdag1 hτdag X S hX]
    constructor
    · intro h; linear_combination h
    · intro h; rw [h, zero_add]

end QOU.MassTheory.Backing.TBetaMarkovFrobeniusCollapse
