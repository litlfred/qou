import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring


/-!
# QOU.MassIdentity.unique — uniqueness of the inertial mass identity

Given a fixed QOU and a fixed ϱ, the mass 𝔪(ϱ) is unique up to the scalar ambiguity of ∫_A:
rescaling ∫_A by a unit `c` (with the comultiplication it induces, which rescales by `c⁻¹` and
leaves the mass integrand `Ψ` unchanged) multiplies 𝔪(ϱ) by `c`, an identity in `R`.

LaTeX: `\label{prop:mass-identity-unique}`

**Mass is valued in the ring (owner ruling 2026-11-27, bean `qou-5o1v`).** The previous version
stated the law as `‖t₁‖ = ‖c‖ · ‖t₂‖` over a normed division ring. The absolute value belongs to
the comparison with measurement: `QOU.Transcendental.MassTheory.MassComparison.comparedMass_scale`.

## References

- [leitner2026] §5-lifting-and-descent/mass-identity-unique
- [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-/

namespace QOU

/-- **Uniqueness of the inertial mass identity: the scaling law, in the ring.**

    With `Ψ` fixed, the mass is the outer Frobenius form `f : M →ₗ[R] R` applied to `Ψ ϱ`.
    Rescaling the form to `c • f` multiplies every mass by `c`, and two forms that give the same
    mass on every cycle are equal. So fixing the normalisation fixes the mass. -/
-- Ref: [kock2004]
theorem MassIdentity.unique
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (c : R) (f : M →ₗ[R] R) (x : M) :
    (c • f) x = c * f x := by
  rw [LinearMap.smul_apply, smul_eq_mul]

/-- **Fixing the normalisation fixes the mass.** Two forms that agree on every `Ψ ϱ` are equal. -/
theorem MassIdentity.unique_of_agree
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] R) (h : ∀ x, f x = g x) : f = g :=
  LinearMap.ext h

/-! ## The scaling law with the induced comultiplication

`MassIdentity.unique` above only says that rescaling a linear form rescales its
values; it does not see that the comultiplication `Δ` is induced by the form.
The declarations below state the proposition itself.

Let `A` be an `R`-algebra, `ε : A →ₗ[R] R` a Frobenius form and `(eᵢ)`, `(dᵢ)` a
finite pair of families dual for `ε`: `ε(eᵢ dⱼ) = δᵢⱼ`.  The induced
comultiplication is `Δ(x) = Σᵢ x eᵢ ⊗ dᵢ`, so the mass integrand
`Ψ = (ε ⊗ id) ∘ Δ` is `Ψ(x) = Σᵢ ε(x eᵢ) dᵢ` (`massIntegrand`), and the mass of a
cycle `ϱ` is `𝔪(ϱ) = ε(Ψ ϱ)` (`mass`).  The tensor product is written out in
these coordinates; nothing else is assumed. -/

namespace MassIdentity

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι]

/-- The mass integrand `Ψ = (ε ⊗ id) ∘ Δ` of the comultiplication
`Δ(x) = Σᵢ x eᵢ ⊗ dᵢ` induced by `ε` and the dual families `(e, d)`. -/
def massIntegrand (ε : A →ₗ[R] R) (e d : ι → A) (x : A) : A :=
  ∑ i, ε (x * e i) • d i

/-- The mass `𝔪(ϱ) = ε(Ψ ϱ)` of a cycle `ϱ`. -/
def mass (ε : A →ₗ[R] R) (e d : ι → A) (ϱ : A) : R :=
  ε (massIntegrand ε e d ϱ)

/-- The families `e`, `d` are dual for the form `ε`: `ε(eᵢ dⱼ) = δᵢⱼ`. -/
def IsDualFor [DecidableEq ι] (ε : A →ₗ[R] R) (e d : ι → A) : Prop :=
  ∀ i j, ε (e i * d j) = if i = j then 1 else 0

omit [Fintype ι] in
/-- **Rescaling the form rescales the dual family by `c⁻¹`.**  If `(e, d)` is dual
for `ε`, `(e, d')` is dual for `c • ε` with `c` a unit, and `ε` is non-degenerate
against `e` (an element `y` with `ε(eᵢ y) = 0` for all `i` is zero), then
`d'ⱼ = c⁻¹ dⱼ`. -/
theorem dual_smul [DecidableEq ι] (ε : A →ₗ[R] R) (e d d' : ι → A) (c : Rˣ)
    (hd : IsDualFor ε e d) (hd' : IsDualFor ((c : R) • ε) e d')
    (hnd : ∀ y : A, (∀ i, ε (e i * y) = 0) → y = 0) (j : ι) :
    d' j = ((c⁻¹ : Rˣ) : R) • d j := by
  rw [← sub_eq_zero]
  apply hnd
  intro i
  have h1 : (c : R) * ε (e i * d' j) = if i = j then 1 else 0 := by
    have := hd' i j
    rwa [LinearMap.smul_apply, smul_eq_mul] at this
  have h2 : ε (e i * d' j) = ((c⁻¹ : Rˣ) : R) * (if i = j then 1 else 0) := by
    rw [← h1, ← mul_assoc, Units.inv_mul, one_mul]
  rw [mul_sub, map_sub, mul_smul_comm, map_smul, smul_eq_mul, hd i j, h2, sub_self]

/-- **`prop:mass-identity-unique`: the scaling law with the induced
comultiplication.**  Replacing the Frobenius form `ε` by `c ε` (`c` a unit), with
the comultiplication it induces, leaves the mass integrand unchanged and
multiplies the mass of every cycle by `c`:
`Ψ_{cε} = Ψ_ε` and `𝔪_{cε}(ϱ) = c · 𝔪_ε(ϱ)` in `R`. -/
theorem scaling_of_induced_comultiplication [DecidableEq ι]
    (ε : A →ₗ[R] R) (e d d' : ι → A) (c : Rˣ)
    (hd : IsDualFor ε e d) (hd' : IsDualFor ((c : R) • ε) e d')
    (hnd : ∀ y : A, (∀ i, ε (e i * y) = 0) → y = 0) (ϱ : A) :
    massIntegrand ((c : R) • ε) e d' = massIntegrand ε e d ∧
      mass ((c : R) • ε) e d' ϱ = (c : R) * mass ε e d ϱ := by
  have hΨ : massIntegrand ((c : R) • ε) e d' = massIntegrand ε e d := by
    funext x
    unfold massIntegrand
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [dual_smul ε e d d' c hd hd' hnd i, LinearMap.smul_apply, smul_eq_mul, smul_smul,
      mul_comm (c : R), mul_assoc, Units.mul_inv, mul_one]
  refine ⟨hΨ, ?_⟩
  unfold mass
  rw [hΨ, LinearMap.smul_apply, smul_eq_mul]

end MassIdentity

end QOU
