import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# QOU.DiracPowerExpansion — the square and fourth power of the Dirac operator

The categorical Dirac operator is `𝒟 = q⁻¹ ∇ + ℏ_q ι_ξ∇` with
`ℏ_q = 1 - q⁻¹`, read as an endomorphism of `A`
(`def:categorical-dirac-operator`).  Write `X` for the endomorphism
representative of `∇`, `Y` for `ι_ξ∇`, `a = q⁻¹` and `b = ℏ_q`.  Then
`𝒟 = a • X + b • Y` in the `R`-algebra `End_C(A)`.

This file proves, over a generic commutative ring `R` and a generic
(noncommutative) `R`-algebra `M` (§7c), what the powers of such an
operator are, and what a cyclic trace sees of them:

* `twoTerm_sq`: `𝒟² = a²X² + ab(XY + YX) + b²Y²`.  The curvature `X²`
  enters **linearly**; there is no quadratic curvature term.
* `trace_twoTerm_sq`: under a cyclic `R`-linear trace `t`,
  `t(𝒟²) = a² t(X²) + 2ab t(XY) + b² t(Y²)`.
* `trace_twoTerm_pow_four`: `t(𝒟⁴)` has leading term `a⁴ t(X²·X²)`, the
  first place a term quadratic in the curvature `X²` appears.
* `trace_rankOne`: the trace of the rank-one map `x ↦ f(s x) • v` is the
  pairing `f(s v)` — the state-coupling term of the Lagrangian is the
  Frobenius pairing of `S(ψ)` with `𝒟ψ`.
* `weights_sum_one`: `q⁻¹ + ℏ_q = 1`.

Nothing here identifies `X²` with the curvature morphism
`F_∇ : A → A ⊗ Ω²(A)`; that needs the endomorphism representative to
respect composition, which is a hypothesis about the representative,
not a theorem.

The link to the categorical operator is proved downstream, in
`QOU.Core.CategoricalDiracOddPair`: `CategoricalDiracOperator.dirac_eq_twoTerm` states
`𝒟 = twoTerm q⁻¹ (1 − q⁻¹) N P` in `End A`, and `reebTerm_eq_even_laplacian` identifies `P`
with the even Laplacian of the odd pair `(∇, (A ◁ ι) ≫ μ)`.

LaTeX: `\label{prop:dirac-power-expansion}`

## References

- [leitner2026] quantum-observable-universes/dirac-power-expansion
- [connes1994] Noncommutative Geometry
-/

namespace QOU.DiracPowerExpansion

section Algebra

variable {R M : Type*} [CommRing R] [Ring M] [Algebra R M]

/-- The two-term operator `a • X + b • Y`.  For the Dirac operator,
`a = q⁻¹`, `b = ℏ_q`, `X = ∇` and `Y = ι_ξ∇`. -/
def twoTerm (a b : R) (X Y : M) : M := a • X + b • Y

/-- **Square of the Dirac operator.**
`(aX + bY)² = a²X² + ab(XY + YX) + b²Y²`. -/
theorem twoTerm_sq (a b : R) (X Y : M) :
    twoTerm a b X Y ^ 2
      = a ^ 2 • X ^ 2 + (a * b) • (X * Y + Y * X) + b ^ 2 • Y ^ 2 := by
  simp only [twoTerm, sq, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    smul_smul, smul_add]
  module

/-- **Traced square.**  For an `R`-linear trace `t` that is cyclic,
`t(𝒟²) = a² t(X²) + 2ab t(XY) + b² t(Y²)`. -/
theorem trace_twoTerm_sq (t : M →ₗ[R] R)
    (hcyc : ∀ x y : M, t (x * y) = t (y * x)) (a b : R) (X Y : M) :
    t (twoTerm a b X Y ^ 2)
      = a ^ 2 * t (X ^ 2) + 2 * a * b * t (X * Y) + b ^ 2 * t (Y ^ 2) := by
  rw [twoTerm_sq]
  simp only [map_add, map_smul, smul_eq_mul]
  rw [hcyc Y X]
  ring

/-- **Traced fourth power.**  Under a cyclic trace the sixteen words of
`(aX + bY)⁴` fall into six rotation classes:
`t(𝒟⁴) = a⁴ t(X⁴) + 4a³b t(X³Y) + 4a²b² t(X²Y²) + 2a²b² t(XYXY)
          + 4ab³ t(XY³) + b⁴ t(Y⁴)`.
The leading term `a⁴ t(X⁴) = a⁴ t(X² · X²)` is the first term quadratic in
the curvature `X²`. -/
theorem trace_twoTerm_pow_four (t : M →ₗ[R] R)
    (hcyc : ∀ x y : M, t (x * y) = t (y * x)) (a b : R) (X Y : M) :
    t (twoTerm a b X Y ^ 4)
      = a ^ 4 * t (X * X * X * X)
        + 4 * a ^ 3 * b * t (X * X * X * Y)
        + 4 * a ^ 2 * b ^ 2 * t (X * X * Y * Y)
        + 2 * a ^ 2 * b ^ 2 * t (X * Y * X * Y)
        + 4 * a * b ^ 3 * t (X * Y * Y * Y)
        + b ^ 4 * t (Y * Y * Y * Y) := by
  -- one cyclic rotation of a right-associated four-letter word
  have rot : ∀ A B C D : M, t (A * (B * (C * D))) = t (B * (C * (D * A))) := by
    intro A B C D
    rw [hcyc A]
    simp only [mul_assoc]
  -- collect each word into its rotation class
  have e1 : t (Y * (X * (X * X))) = t (X * (X * (X * Y))) := rot Y X X X
  have e2 : t (X * (Y * (X * X))) = t (X * (X * (X * Y))) := (rot X Y X X).trans e1
  have e3 : t (X * (X * (Y * X))) = t (X * (X * (X * Y))) := (rot X X Y X).trans e2
  have e4 : t (Y * (X * (X * Y))) = t (X * (X * (Y * Y))) := rot Y X X Y
  have e5 : t (Y * (Y * (X * X))) = t (X * (X * (Y * Y))) := (rot Y Y X X).trans e4
  have e6 : t (X * (Y * (Y * X))) = t (X * (X * (Y * Y))) := (rot X Y Y X).trans e5
  have e7 : t (Y * (X * (Y * X))) = t (X * (Y * (X * Y))) := rot Y X Y X
  have e8 : t (Y * (X * (Y * Y))) = t (X * (Y * (Y * Y))) := rot Y X Y Y
  have e9 : t (Y * (Y * (X * Y))) = t (X * (Y * (Y * Y))) := (rot Y Y X Y).trans e8
  have e10 : t (Y * (Y * (Y * X))) = t (X * (Y * (Y * Y))) := (rot Y Y Y X).trans e9
  simp only [twoTerm, pow_succ, pow_zero, one_mul, add_mul, mul_add, smul_mul_assoc,
    mul_smul_comm, mul_assoc, map_add, map_smul, smul_eq_mul]
  simp only [e1, e2, e3, e4, e5, e6, e7, e8, e9, e10]
  ring

/-- **Rank-one trace.**  The trace of `x ↦ f(s * x) • v` is `f(s * v)`.
With `f = ∫_A`, `s = S(ψ)` and `v = 𝒟ψ`, this is the state-coupling term
`tr(𝒟 ∘ ψ ∘ ψ*) = ∫_A S(ψ)·𝒟ψ` of the categorical Lagrangian. -/
theorem trace_rankOne [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] R) (s v : M) :
    LinearMap.trace R M ((f ∘ₗ LinearMap.mulLeft R s).smulRight v)
      = f (s * v) := by
  rw [LinearMap.trace_smulRight]
  rfl

end Algebra

/-- **The two Dirac weights sum to one.**  `q⁻¹ + (1 - q⁻¹) = 1`. -/
theorem weights_sum_one {K : Type*} [CommRing K] (q : Kˣ) :
    ((q⁻¹ : Kˣ) : K) + (1 - ↑q⁻¹) = 1 := by ring

/-- **All items of the page**, for `D = q⁻¹ X + ħ Y` with `ħ = 1 - q⁻¹`, in any algebra `M` in place of the
endomorphism algebra: (1) the square; (2), (3) the traces of the square and of the fourth power, for a
cyclic trace `t`; (4) the trace of the rank-one endomorphism `a ↦ f (s a) v`; (5) the weights add up to
`1`, and the weights of the square are integer polynomials in `q⁻¹`. -/
theorem dirac_power_expansion {R : Type*} [CommRing R] (q : Rˣ) :
    (∀ {M : Type*} [Ring M] [Algebra R M] (X Y : M),
      let p : R := ((q⁻¹ : Rˣ) : R)
      let D := p • X + (1 - p) • Y
      D ^ 2 = p ^ 2 • X ^ 2 + (p * (1 - p)) • (X * Y + Y * X) + (1 - p) ^ 2 • Y ^ 2 ∧
      ∀ t : M →ₗ[R] R, (∀ x y, t (x * y) = t (y * x)) →
        t (D ^ 2) = p ^ 2 * t (X ^ 2) + 2 * p * (1 - p) * t (X * Y) + (1 - p) ^ 2 * t (Y ^ 2) ∧
        t (D ^ 4) = p ^ 4 * t (X * X * X * X) + 4 * p ^ 3 * (1 - p) * t (X * X * X * Y)
          + 4 * p ^ 2 * (1 - p) ^ 2 * t (X * X * Y * Y) + 2 * p ^ 2 * (1 - p) ^ 2 * t (X * Y * X * Y)
          + 4 * p * (1 - p) ^ 3 * t (X * Y * Y * Y) + (1 - p) ^ 4 * t (Y * Y * Y * Y)) ∧
    (∀ {A : Type*} [Ring A] [Algebra R A] [Module.Free R A] [Module.Finite R A] (f : A →ₗ[R] R) (s v : A),
      LinearMap.trace R A ((f ∘ₗ LinearMap.mulLeft R s).smulRight v) = f (s * v)) ∧
    ((q⁻¹ : Rˣ) : R) + (1 - ((q⁻¹ : Rˣ) : R)) = 1 ∧
    ∀ x ∈ ({((q⁻¹ : Rˣ) : R) ^ 2, ((q⁻¹ : Rˣ) : R) * (1 - ((q⁻¹ : Rˣ) : R)),
      (1 - ((q⁻¹ : Rˣ) : R)) ^ 2} : Set R), x ∈ Subring.closure {((q⁻¹ : Rˣ) : R)} := by
  refine ⟨fun X Y => ⟨twoTerm_sq _ _ X Y, fun t ht => ⟨trace_twoTerm_sq t ht _ _ X Y,
    trace_twoTerm_pow_four t ht _ _ X Y⟩⟩, trace_rankOne, weights_sum_one q, ?_⟩
  have h : ((q⁻¹ : Rˣ) : R) ∈ Subring.closure {((q⁻¹ : Rˣ) : R)} := Subring.subset_closure rfl
  have h' := Subring.sub_mem _ (Subring.one_mem _) h
  rintro x (rfl | rfl | rfl)
  exacts [Subring.pow_mem _ h 2, Subring.mul_mem _ h h', Subring.pow_mem _ h' 2]

end QOU.DiracPowerExpansion
