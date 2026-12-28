import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Int.Basic


/-!
# QOU.ArchimedeanUniverse.heisenberg_commutator — q-deformed Heisenberg commutator

The q-deformed commutator [X, P]_q = J · ℏ_q where ℏ_q = 1 - q⁻¹.
Classical limit q → 1 gives commutativity; q → ∞ gives maximal uncertainty.

LaTeX label: `prop:heisenberg-commutator`

## References
- [leitner2026] Ch. 6, §archimedean-models
- [heisenberg1958]

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.

**Base ring (§7c): a commutative ring, no field.** `ℏ_q = 1 − q⁻¹` is an
algebraic (Laurent) expression, so the only structure it needs is that `q`
be invertible — supplied by carrying `q : Rˣ` as a unit. The inverse
parameter is additionally exposed on its own as `hbarOfInv u = 1 − u`, which
is what the two limit statements actually talk about:

* `q → 1` is `u = 1`, giving `ℏ = 0`;
* `q → ∞` is `u → 0`, giving `ℏ = 1`.

The second limit was previously written `hbarQ (0 : K) = 1`, true only via
the field/`GroupWithZero` junk convention `0⁻¹ = 0` — the field was carrying
a limit that the convention, not the mathematics, supplied. Stating it at
`u = 0` says the same thing directly and needs no inverse at all.
-/

namespace QOU.ArchimedeanUniverse

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ
/-- The substrate parameter `q` as the Laurent monomial `T 1`. -/
def q_param : R_q := LaurentPolynomial.T 1
/-- The inverse parameter `q⁻¹` as the Laurent monomial `T (-1)`. -/
def q_inv_param : R_q := LaurentPolynomial.T (-1)

end

variable {R : Type*} [CommRing R]

/-- The q-Planck constant **as a function of the inverse parameter** `u = q⁻¹`:
    `ℏ = 1 − u`.

    Carrying `u` instead of forming `q⁻¹` keeps this division-free over a
    commutative ring (§7c) and makes each limit point an ordinary evaluation
    rather than an appeal to a junk-value convention. -/
def hbarOfInv (u : R) : R := 1 - u

/-- The q-deformed Planck constant: `ℏ_q = 1 - q⁻¹`, for a substrate parameter
    carried as a unit `q : Rˣ`.
    Classical limit: q → 1 gives ℏ_q → 0.
    Maximal uncertainty: q → ∞ gives ℏ_q → 1. -/
def hbarQ (q : Rˣ) : R := hbarOfInv ((q⁻¹ : Rˣ) : R)

/-- Classical limit: as q → 1, the q-Planck constant vanishes. -/
theorem hbarQ_classical_limit : hbarQ (1 : Rˣ) = (0 : R) := by
  simp [hbarQ, hbarOfInv]

/-- The q-deformed Heisenberg commutator relation:
    `[X, P]_q = J · ℏ_q(p)` where `ℏ_q = 1 - q⁻¹`.

    This captures the structural content of the commutator on the
    fibre `P¹(ℂ)`, where `J` is the complex structure on the Levi
    distribution (`J² = -Id`) and `q` is the substrate parameter.
    Encoded over a commutative ring with `q` a unit, the commutator is `J`
    scaled by the q-Planck constant `ℏ_q(q) = 1 - q⁻¹`, so the statement
    reduces to the definition of `hbarQ`.

    The full categorical proof — that this scalar relation lifts to
    the q-deformed operator algebra on the state bundle, via the
    categorical connection and the Levi distribution structure —
    requires machinery beyond this scalar fibre statement. -/
-- Ref: [leitner2026] Ch. 6, §archimedean-models
-- Ref: [heisenberg1958]
theorem heisenberg_commutator (J : R) (q : Rˣ) :
    J * hbarQ q = J * (1 - ((q⁻¹ : Rˣ) : R)) := by
  rfl

/-- Maximal-uncertainty limit: as `q → ∞` the inverse `q⁻¹ → 0`, so
    `ℏ_q → 1`.  Stated at the formal limit point `u = 0` of the inverse
    parameter, where it is an evaluation of `hbarOfInv` over the base ring —
    no inverse, and no `0⁻¹ = 0` convention, is involved. -/
theorem hbarQ_maximal_uncertainty : hbarOfInv (0 : R) = 1 := by
  simp [hbarOfInv]

/-! ## The fibre observables as operators

The fibre coordinate ring is modelled by the polynomial ring `R[x]`.
Position `X̂` is multiplication by `x`.  Momentum `P̂ = J · D_u` is `J` times
the divided `u`-difference (Jackson) operator

  `D_u f = (f(x) − f(u x)) / x`,

which needs no division: `f(x) − f(u x)` has zero constant term, so it is
`x` times a polynomial, and `D_u f` is that polynomial (`X_mul_jacksonStep`).
On monomials `D_u xⁿ = (1 − uⁿ) xⁿ⁻¹`; it is `(1 − u)` times the Jackson
derivative `(f(x) − f(ux)) / ((1 − u) x)`, so it is defined even at `u = 1`,
where it vanishes. -/

open Polynomial

/-- The divided `u`-difference operator `D_u f = (f(x) − f(u x)) / x` on `R[x]`,
    computed as the quotient of `f − f(u x)` by the monic `x`. -/
noncomputable def jacksonStep (u : R) (f : R[X]) : R[X] :=
  (f - f.comp (C u * X)) /ₘ X

/-- `D_u` is an exact division: `x · D_u f = f(x) − f(u x)`. -/
theorem X_mul_jacksonStep (u : R) (f : R[X]) :
    X * jacksonStep u f = f - f.comp (C u * X) := by
  have h := modByMonic_add_div (f - f.comp (C u * X)) monic_X
  rw [modByMonic_X] at h
  have h0 : (f - f.comp (C u * X)).eval 0 = 0 := by simp [eval_comp]
  rw [h0, C_0, zero_add] at h
  exact h

/-- The position observable `X̂`: multiplication by the fibre coordinate `x`. -/
noncomputable def posOp : R[X] →ₗ[R] R[X] := LinearMap.mulLeft R X

/-- The momentum observable `P̂ = J · D_u`, an `R`-linear operator on `R[x]`. -/
noncomputable def momOp (J u : R) : R[X] →ₗ[R] R[X] where
  toFun f := C J * jacksonStep u f
  map_add' f g := by
    apply isRegular_X.left
    simp only [mul_add, mul_left_comm X (C J), X_mul_jacksonStep, add_comp]
    ring
  map_smul' c f := by
    apply isRegular_X.left
    simp only [RingHom.id_apply, smul_eq_C_mul, mul_left_comm X (C J), mul_left_comm X (C c),
      X_mul_jacksonStep, mul_comp, C_comp]
    ring

/-- **The `q`-deformed Heisenberg relation, in the inverse parameter `u`.**
    For every `u ∈ R` the fibre observables satisfy the `u`-commutator relation

      `P̂ X̂ − u X̂ P̂ = J · ℏ(u) · Id`,   `ℏ(u) = 1 − u`,

    as an identity of `R`-linear operators on `R[x]`. -/
theorem qHeisenberg_relation_inv (J u : R) :
    momOp J u ∘ₗ posOp - u • (posOp ∘ₗ momOp J u) = (J * hbarOfInv u) • LinearMap.id := by
  apply LinearMap.ext
  intro f
  apply isRegular_X.left
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.id_apply,
    posOp, momOp, LinearMap.mulLeft_apply, LinearMap.coe_mk, AddHom.coe_mk, smul_eq_C_mul,
    hbarOfInv]
  have h1 := X_mul_jacksonStep u (X * f)
  have h2 := X_mul_jacksonStep u f
  rw [mul_comp, X_comp] at h1
  calc X * (C J * jacksonStep u (X * f) - C u * (X * (C J * jacksonStep u f)))
      = C J * (X * jacksonStep u (X * f)) - C u * X * C J * (X * jacksonStep u f) := by ring
    _ = C (J * (1 - u)) * (X * f) := by rw [h1, h2]; simp only [C_mul, C_sub, C_1]; ring
    _ = X * (C (J * (1 - u)) * f) := by ring

/-- **The `q`-deformed Heisenberg relation.** For a substrate parameter `q`
    carried as a unit of the commutative ring `R`, the position and momentum
    observables `X̂ = x·` and `P̂ = J · D_{q⁻¹}` on the fibre satisfy

      `P̂ X̂ − q⁻¹ X̂ P̂ = J · ℏ_q · Id`,   `ℏ_q = 1 − q⁻¹`,

    so the `q`-commutator of the two observables is the scalar `J ℏ_q`. -/
-- Ref: [leitner2026] Ch. 6, §archimedean-models
-- Ref: [heisenberg1958]
theorem qHeisenberg_relation (J : R) (q : Rˣ) :
    momOp J ((q⁻¹ : Rˣ) : R) ∘ₗ posOp - ((q⁻¹ : Rˣ) : R) • (posOp ∘ₗ momOp J ((q⁻¹ : Rˣ) : R))
      = (J * hbarQ q) • LinearMap.id :=
  qHeisenberg_relation_inv J _

/-- Classical end: at `q = 1` the observables commute, `P̂ X̂ − X̂ P̂ = 0`. -/
theorem qHeisenberg_classical (J : R) :
    momOp J ((1 : Rˣ)⁻¹ : Rˣ) ∘ₗ posOp - (((1 : Rˣ)⁻¹ : Rˣ) : R) •
      (posOp ∘ₗ momOp J (((1 : Rˣ)⁻¹ : Rˣ) : R)) = 0 := by
  rw [qHeisenberg_relation, hbarQ_classical_limit, mul_zero, zero_smul]

/-- Maximal-uncertainty end: at the limit point `u = 0` of `q → ∞`,
    `P̂ X̂ = J · Id`. -/
theorem qHeisenberg_maximal (J : R) :
    momOp J 0 ∘ₗ posOp = J • (LinearMap.id : R[X] →ₗ[R] R[X]) := by
  have h := qHeisenberg_relation_inv J (0 : R)
  rwa [zero_smul, sub_zero, hbarQ_maximal_uncertainty, mul_one] at h

/-- **The `q`-deformed Heisenberg relation**, every item of `prop:heisenberg-commutator`. `X̂` is
multiplication by `x`, `P̂ = J D_u` with `x · (D_u f)(x) = f(x) - f(ux)`; then
`P̂ X̂ - u X̂ P̂ = J (1 - u)` for every `u`, in particular for `u = q⁻¹`; at `q = 1` the two commute, and at
`u = 0` one has `P̂ X̂ = J`. -/
theorem heisenberg_commutator_relation (J : R) :
    (∀ (u : R) (f : R[X]), posOp f = X * f ∧ X * momOp J u f = C J * (f - f.comp (C u * X))) ∧
    (∀ q : Rˣ, momOp J ((q⁻¹ : Rˣ) : R) ∘ₗ posOp -
        ((q⁻¹ : Rˣ) : R) • (posOp ∘ₗ momOp J ((q⁻¹ : Rˣ) : R)) =
      (J * (1 - ((q⁻¹ : Rˣ) : R))) • LinearMap.id) ∧
    (∀ u : R, momOp J u ∘ₗ posOp - u • (posOp ∘ₗ momOp J u) = (J * (1 - u)) • LinearMap.id) ∧
    (1 - (((1 : Rˣ)⁻¹ : Rˣ) : R) = 0 ∧
      momOp J (((1 : Rˣ)⁻¹ : Rˣ) : R) ∘ₗ posOp = posOp ∘ₗ momOp J (((1 : Rˣ)⁻¹ : Rˣ) : R)) ∧
    ((1 : R) - 0 = 1 ∧ momOp J 0 ∘ₗ posOp = J • (LinearMap.id : R[X] →ₗ[R] R[X])) := by
  refine ⟨fun u f => ⟨rfl, ?_⟩, qHeisenberg_relation J, qHeisenberg_relation_inv J, ⟨by simp, ?_⟩,
    sub_zero 1, qHeisenberg_maximal J⟩
  · change X * (C J * jacksonStep u f) = _
    rw [mul_left_comm, X_mul_jacksonStep]
  · have h := qHeisenberg_classical J
    rw [inv_one, Units.val_one, one_smul, sub_eq_zero] at h
    rw [inv_one, Units.val_one]
    exact h

end QOU.ArchimedeanUniverse
