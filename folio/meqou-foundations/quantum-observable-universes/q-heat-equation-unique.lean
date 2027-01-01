import Mathlib.Algebra.DirectSum.Decomposition
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

/-!
# prop:q-heat-equation-unique — uniqueness of the solution of the `q`-heat equation

With the conventions of `prop:q-heat-equation-exists` (repeated here so the file compiles on
its own): over any commutative ring and for any `R`-linear `Δ`, the divided-power solution
of `∂ₜ u = -Δ u` with `u(0) = u₀` is unique (`exists_unique`); when every `n!` is a unit,
so is the ordinary-series solution (`exists_unique_ordinary`). If `V = ⊕ V_j` with
`Δ(V_j) ⊆ V_j`, each projection `π_j` commutes with `Δ` (`comm_of_invariant`), and
`π_j u` is the solution with initial datum `π_j u₀`, the divided-power exponential of
`-Δ|_{V_j}` (`proj_solution`).

LaTeX: `\label{prop:q-heat-equation-unique}`

## References

- [leitner2026] §2-quantum-observable-universes/q-heat-equation-unique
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

/-- **Existence and uniqueness (divided powers).** Over any commutative ring, for every
`R`-linear `Δ` and every `u₀`, the equation `∂ₜ u = -Δ u` has exactly one divided-power solution
with `u(0) = u₀`, namely `uₙ = (-Δ)ⁿ u₀`. -/
theorem exists_unique (Δ : V →ₗ[R] V) (u₀ : V) :
    ∃! u : ℕ → V, u 0 = u₀ ∧ IsSolution Δ u := by
  refine ⟨expSol Δ u₀, ⟨expSol_zero Δ u₀, expSol_isSolution Δ u₀⟩, ?_⟩
  rintro u ⟨hu0, hu⟩
  funext n
  induction n with
  | zero => rw [hu0, expSol_zero]
  | succ n ih =>
    have h := congrFun hu n
    have h' := congrFun (expSol_isSolution Δ u₀) n
    simp only [dpDeriv] at h h'
    rw [h, h', ih]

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

/-- A projection `p` (`p ∘ p = p`) whose range and kernel are both `Δ`-invariant commutes with
`Δ`. This is the case for the projection onto a summand `V_j` of `V = ⊕ V_j` when
`Δ(V_j) ⊆ V_j` for every `j`. -/
theorem comm_of_invariant (p Δ : V →ₗ[R] V) (hp : ∀ v, p (p v) = p v)
    (hrange : ∀ v, p (Δ (p v)) = Δ (p v)) (hker : ∀ v, p v = 0 → p (Δ v) = 0) (v : V) :
    p (Δ v) = Δ (p v) := by
  have hk : p (v - p v) = 0 := by rw [map_sub, hp, sub_self]
  have := hker _ hk
  rw [map_sub, map_sub, hrange, sub_eq_zero] at this
  exact this

/-- **The solution component by component.** If `p` commutes with `Δ`, then `p ∘ u` is the
solution with initial datum `p u₀`: `p uₙ = (-Δ)ⁿ (p u₀)`. -/
theorem proj_solution (Δ p : V →ₗ[R] V) (hcomm : ∀ v, p (Δ v) = Δ (p v)) (u₀ : V)
    {u : ℕ → V} (hu0 : u 0 = u₀) (hu : IsSolution Δ u) (n : ℕ) :
    p (u n) = expSol Δ (p u₀) n := by
  have hsol : IsSolution Δ (fun n => p (u n)) := by
    funext n
    have h := congrFun hu n
    simp only [dpDeriv] at h ⊢
    rw [h, map_neg, hcomm]
  have := (exists_unique Δ (p u₀)).unique ⟨by simp [hu0], hsol⟩
    ⟨expSol_zero Δ (p u₀), expSol_isSolution Δ (p u₀)⟩
  exact congrFun this n

/-! ### Every item of the proposition in one statement -/

section Graded

variable {ι : Type*} [DecidableEq ι] (W : ι → Submodule R V) [DirectSum.Decomposition W]

/-- The projection onto a summand commutes with an operator that preserves every summand. -/
theorem decompose_comm (Δ : V →ₗ[R] V) (h : ∀ j, ∀ v ∈ W j, Δ v ∈ W j) (j : ι) (v : V) :
    DirectSum.decompose W (Δ v) j = Δ.restrict (h j) (DirectSum.decompose W v j) := by
  induction v using DirectSum.Decomposition.inductionOn W with
  | zero => simp
  | @homogeneous i m =>
    apply Subtype.ext
    rw [LinearMap.restrict_coe_apply]
    by_cases e : i = j
    · subst e
      rw [DirectSum.decompose_of_mem_same W (h i m m.2), DirectSum.decompose_of_mem_same W m.2]
    · rw [DirectSum.decompose_of_mem_ne W (h i m m.2) e, DirectSum.decompose_of_mem_ne W m.2 e, map_zero]
  | add a b ha hb => rw [map_add, DirectSum.decompose_add, DirectSum.add_apply, ha, hb,
      DirectSum.decompose_add, DirectSum.add_apply, map_add]

/-- **Every item of `prop:q-heat-equation-unique`.** (1) Over a commutative ring, the equation `∂ₜ u = -Δ u` has exactly one
divided-power solution with `u(0) = u₀`, namely `uₙ = (-Δ)ⁿ u₀`; if every `n!` is a unit, it has exactly one ordinary power series
solution. (2) If `V` is the direct sum of submodules `V_j` with `Δ V_j ⊆ V_j`, each projection `π_j` commutes with `Δ`, and the
component `π_j u` of the solution is the solution in `V_j` with initial datum `π_j u₀`: its coefficients are `(-Δ|_{V_j})ⁿ (π_j u₀)`. -/
theorem q_heat_equation_unique_every_item (Δ : V →ₗ[R] V) :
    (∀ u₀ : V, (∃! u : ℕ → V, u 0 = u₀ ∧ IsSolution Δ u) ∧ (∀ u : ℕ → V, u 0 = u₀ → IsSolution Δ u → ∀ n, u n = ((-Δ) ^ n) u₀) ∧
      ((∀ n : ℕ, IsUnit (n.factorial : R)) → ∃! c : ℕ → V, c 0 = u₀ ∧ ∀ n : ℕ, ((n : R) + 1) • c (n + 1) = -Δ (c n))) ∧
    ∀ h : ∀ j, ∀ v ∈ W j, Δ v ∈ W j, ∀ j,
      (∀ v, (DirectSum.decompose W (Δ v) j : V) = Δ (DirectSum.decompose W v j)) ∧
      ∀ (u₀ : V) (u : ℕ → V), u 0 = u₀ → IsSolution Δ u →
        IsSolution (Δ.restrict (h j)) (fun n => DirectSum.decompose W (u n) j) ∧
        ∀ n, DirectSum.decompose W (u n) j = ((-Δ.restrict (h j)) ^ n) (DirectSum.decompose W u₀ j) := by
  have uni : ∀ {M : Type _} [AddCommGroup M] [Module R M] (D : M →ₗ[R] M) (u : ℕ → M), IsSolution D u → ∀ n, u n = ((-D) ^ n) (u 0) :=
    fun D u hu n => congrFun ((exists_unique D (u 0)).unique ⟨rfl, hu⟩ ⟨expSol_zero D (u 0), expSol_isSolution D (u 0)⟩) n
  refine ⟨fun u₀ => ⟨exists_unique Δ u₀, fun u h0 hu n => h0 ▸ uni Δ u hu n, fun hf => exists_unique_ordinary hf Δ u₀⟩,
    fun h j => ⟨fun v => ?_, fun u₀ u h0 hu => ?_⟩⟩
  · rw [decompose_comm W Δ h, LinearMap.restrict_coe_apply]
  · have hs : IsSolution (Δ.restrict (h j)) (fun n => DirectSum.decompose W (u n) j) := by
      funext n
      have h1 : u (n + 1) = -Δ (u n) := congrFun hu n
      change DirectSum.decompose W (u (n + 1)) j = _
      rw [h1, DirectSum.decompose_neg]
      exact (DFinsupp.neg_apply _ _).trans (congrArg Neg.neg (decompose_comm W Δ h j (u n)))
    exact ⟨hs, fun n => by rw [← h0]; exact uni _ _ hs n⟩

end Graded

end QOU.QHeatEquation
