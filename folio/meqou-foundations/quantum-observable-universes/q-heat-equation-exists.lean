import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

/-!
# prop:q-heat-equation-exists — formal solution of the `q`-heat equation

A formal solution is a divided-power series `u = ∑ₙ uₙ t^[n]` with coefficients in `V`,
kept as its coefficient sequence; `∂ₜ t^[n+1] = t^[n]` makes `∂ₜ` the shift (`dpDeriv`).
For an `R`-linear `Δ` (the `q`-Laplacian), `uₙ = (-Δ)ⁿ u₀` solves `∂ₜ u = -Δ u` with
`u(0) = u₀` (`exists_solution`), over any commutative ring: no `1/n!` appears. When every
`n!` is a unit, the ordinary series `∑ cₙ tⁿ` with `n! cₙ = (-Δ)ⁿ u₀` is a solution in
`V⟦t⟧` (`exists_solution_ordinary`).

LaTeX: `\label{prop:q-heat-equation-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/q-heat-equation-exists
- [keigher1997] Keigher, On the ring of Hurwitz series, Comm. Algebra 25 (1997) 1845–1859
-/

set_option autoImplicit false

namespace QOU.QHeatEquation

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- The time derivative of a divided-power series `∑ₙ uₙ t^[n]` with coefficients in `V`,
stored as its coefficient sequence: since `∂ₜ t^[n+1] = t^[n]`, it shifts the sequence. -/
def dpDeriv (u : ℕ → V) : ℕ → V := fun n => u (n + 1)

/-- `u` solves the `q`-heat equation `∂ₜ u = -Δ u`, coefficient by coefficient. -/
def IsSolution (Δ : V →ₗ[R] V) (u : ℕ → V) : Prop := dpDeriv u = fun n => -Δ (u n)

/-- The divided-power exponential `exp(-tΔ) u₀ = ∑ₙ ((-Δ)ⁿ u₀) t^[n]`. -/
def expSol (Δ : V →ₗ[R] V) (u₀ : V) : ℕ → V := fun n => ((-Δ) ^ n) u₀

theorem expSol_zero (Δ : V →ₗ[R] V) (u₀ : V) : expSol Δ u₀ 0 = u₀ := by simp [expSol]

theorem expSol_isSolution (Δ : V →ₗ[R] V) (u₀ : V) : IsSolution Δ (expSol Δ u₀) := by
  funext n
  simp [dpDeriv, expSol, pow_succ', Module.End.mul_apply]

/-- **The ordinary power series form.** If every `n!` is a unit of `R`, the equation
`∂ₜ u = -Δ u` for `u = ∑ₙ cₙ tⁿ ∈ V⟦t⟧`, that is `(n + 1) c_{n+1} = -Δ cₙ`, has exactly one
solution with `c₀ = u₀`. -/
theorem exists_unique_ordinary (hfact : ∀ n : ℕ, IsUnit (n.factorial : R))
    (Δ : V →ₗ[R] V) (u₀ : V) :
    ∃! c : ℕ → V, c 0 = u₀ ∧ ∀ n : ℕ, ((n : R) + 1) • c (n + 1) = -Δ (c n) := by
  have hu : ∀ n : ℕ, IsUnit ((n : R) + 1) := fun n => by
    have h := hfact (n + 1)
    rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ] at h
    exact isUnit_of_mul_isUnit_left h
  let c : ℕ → V := fun n => Nat.rec u₀ (fun k ck => (hu k).unit⁻¹ • (-Δ ck)) n
  refine ⟨c, ⟨rfl, fun n => ?_⟩, ?_⟩
  · show ((n : R) + 1) • ((hu n).unit⁻¹ • (-Δ (c n))) = -Δ (c n)
    rw [Units.smul_def, smul_smul, IsUnit.mul_val_inv, one_smul]
  · rintro c' ⟨hc0, hc⟩
    funext n
    induction n with
    | zero => exact hc0
    | succ n ih =>
      have h := hc n
      rw [ih] at h
      show c' (n + 1) = (hu n).unit⁻¹ • (-Δ (c n))
      rw [← h, Units.smul_def, smul_smul, IsUnit.val_inv_mul, one_smul]

/-- The ordinary coefficients are the divided-power ones divided by `n!`:
`n! • cₙ = (-Δ)ⁿ u₀`. -/
theorem factorial_smul_coeff (Δ : V →ₗ[R] V) (u₀ : V) {c : ℕ → V} (hc0 : c 0 = u₀)
    (hc : ∀ n : ℕ, ((n : R) + 1) • c (n + 1) = -Δ (c n)) (n : ℕ) :
    ((n.factorial : ℕ) : R) • c n = expSol Δ u₀ n := by
  induction n with
  | zero => simp [hc0, expSol]
  | succ n ih =>
    rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, mul_comm, mul_smul, hc n,
      smul_neg, ← map_smul, ih]
    simp [expSol, pow_succ', Module.End.mul_apply]

/-- **Existence (divided powers).** Over any commutative ring, for every `R`-linear `Δ` and
every `u₀`, the divided-power series `u = ∑ₙ ((-Δ)ⁿ u₀) t^[n]` satisfies `u(0) = u₀` and
`∂ₜ u = -Δ u`. -/
theorem exists_solution (Δ : V →ₗ[R] V) (u₀ : V) :
    ∃ u : ℕ → V, u 0 = u₀ ∧ IsSolution Δ u ∧ ∀ n, u n = ((-Δ) ^ n) u₀ :=
  ⟨expSol Δ u₀, expSol_zero Δ u₀, expSol_isSolution Δ u₀, fun _ => rfl⟩

/-- **Existence (ordinary power series).** If every `n!` is a unit of `R`, the series
`u = ∑ₙ cₙ tⁿ` with `n! cₙ = (-Δ)ⁿ u₀` satisfies `c₀ = u₀` and `(n + 1) c_{n+1} = -Δ cₙ`,
which is `∂ₜ u = -Δ u` coefficient by coefficient. -/
theorem exists_solution_ordinary (hfact : ∀ n : ℕ, IsUnit (n.factorial : R))
    (Δ : V →ₗ[R] V) (u₀ : V) :
    ∃ c : ℕ → V, c 0 = u₀ ∧ (∀ n : ℕ, ((n : R) + 1) • c (n + 1) = -Δ (c n)) ∧
      ∀ n : ℕ, ((n.factorial : ℕ) : R) • c n = ((-Δ) ^ n) u₀ := by
  obtain ⟨c, ⟨hc0, hc⟩, -⟩ := exists_unique_ordinary hfact Δ u₀
  exact ⟨c, hc0, hc, factorial_smul_coeff Δ u₀ hc0 hc⟩

/-- **Existence, both forms.** The statement of `prop:q-heat-equation-exists`: over any
commutative ring the divided-power solution exists, and, if every `n!` is a unit of `R`, so
does the ordinary power-series solution with `n! cₙ = (-Δ)ⁿ u₀`. -/
theorem exists_solution_both (Δ : V →ₗ[R] V) (u₀ : V) :
    (∃ u : ℕ → V, u 0 = u₀ ∧ IsSolution Δ u ∧ ∀ n, u n = ((-Δ) ^ n) u₀) ∧
    ((∀ n : ℕ, IsUnit (n.factorial : R)) →
      ∃ c : ℕ → V, c 0 = u₀ ∧ (∀ n : ℕ, ((n : R) + 1) • c (n + 1) = -Δ (c n)) ∧
        ∀ n : ℕ, ((n.factorial : ℕ) : R) • c n = ((-Δ) ^ n) u₀) :=
  ⟨exists_solution Δ u₀, fun hfact => exists_solution_ordinary hfact Δ u₀⟩

end QOU.QHeatEquation
