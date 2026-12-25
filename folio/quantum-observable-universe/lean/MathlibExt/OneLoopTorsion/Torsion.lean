import MathlibExt.OneLoopTorsion.FamilyDet
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Algebra.Ring.NegOnePow

/-!
# The torsion of a based complex with one class in degrees one and two, over a commutative ring

Let `d₀ : C₀ → C₁`, `d₁ : C₁ → C₂` be a complex of free based modules of the ranks `r`, `k`, `k + 1 - (r + 1)`,
as for the adjoint cohomology of a knot group with `k` generators and one relation fewer. Over a field
and for a parabolic representation of a hyperbolic knot, `H¹` and `H²` are lines. A basis of `H¹` is
fixed by a functional `lam` on `C₁` (the value on a meridian), one of `H²` by a functional `phi` on `C₂`
(the pairing with the boundary torus). The torsion is then the ratio of the determinants of the two bases
of the complex. To say this over any commutative ring, without a choice of complements, we use test data: a linear map
`pi : C₁ → C₀` and a vector `u` of `C₂`. The square map

`(c, t) ↦ (d₁ c + t u, pi c, lam c)`, from `C₁ ⊕ A` to `C₂ ⊕ C₀ ⊕ A`,

has the determinant `± τ⁻¹ det (pi d₀) phi(u)` for all test data. Here `τ` is the Reidemeister torsion, and
`HasInvTorsion c t` is this statement with `c` times the determinant on the left and `t` for `c τ⁻¹`: it
needs no division.

* `HasInvTorsion`: the definition.
-/

set_option autoImplicit false

namespace OneLoopTorsion

variable {A ι κ μ : Type*} [CommRing A]

/-- The square map `(c, t) ↦ (d₁ c + t u, pi c, lam c)`. -/
def torsionMap (d₁ : (ι → A) →ₗ[A] κ → A) (lam : (ι → A) →ₗ[A] A) (pi : (ι → A) →ₗ[A] μ → A)
    (u : κ → A) : (ι ⊕ Unit → A) →ₗ[A] κ ⊕ μ ⊕ Unit → A where
  toFun X := Sum.elim (d₁ (X ∘ Sum.inl) + X (Sum.inr ()) • u)
    (Sum.elim (pi (X ∘ Sum.inl)) fun _ => lam (X ∘ Sum.inl))
  map_add' X Y := by
    have h : (X + Y) ∘ Sum.inl = X ∘ Sum.inl + Y ∘ (Sum.inl : ι → ι ⊕ Unit) := rfl
    rw [h]
    ext (i | i | i)
    · simp [add_mul]; ring
    · simp
    · simp
  map_smul' c X := by
    have h : (c • X) ∘ Sum.inl = c • X ∘ (Sum.inl : ι → ι ⊕ Unit) := rfl
    rw [h]
    ext (i | i | i)
    · simp [mul_add, mul_assoc]
    · simp
    · simp

variable [Fintype ι] [DecidableEq ι] [Fintype μ] [DecidableEq μ]

/-- **The inverse torsion**, times `c`, is `± t`: for some, and then for every, order `e` of the bases, and for all
test data `pi`, `u`. -/
def HasInvTorsion (d₀ : (μ → A) →ₗ[A] ι → A) (d₁ : (ι → A) →ₗ[A] κ → A) (lam : (ι → A) →ₗ[A] A)
    (phi : (κ → A) →ₗ[A] A) (c t : A) : Prop :=
  ∀ e : ι ⊕ Unit ≃ κ ⊕ μ ⊕ Unit, ∃ ε : ℤˣ, ∀ (pi : (ι → A) →ₗ[A] μ → A) (u : κ → A),
    c * LinearMap.det (LinearMap.funLeft A A e ∘ₗ torsionMap d₁ lam pi u) =
      ((ε : ℤ) : A) * t * LinearMap.det (pi ∘ₗ d₀) * phi u

/-- The determinant of a permutation of the coordinates. -/
theorem det_funLeft (e : Equiv.Perm ι) :
    LinearMap.det (LinearMap.funLeft A A e) = ((Equiv.Perm.sign e : ℤ) : A) := by
  have h : (fun j : ι => LinearMap.funLeft A A e (Pi.single j 1)) = fun j => Pi.single (e.symm j) 1 := by
    ext j i
    simp [LinearMap.funLeft_apply, Pi.single_apply, Equiv.eq_symm_apply]
  rw [← famDet_single, h, famDet_perm e.symm fun j => Pi.single j 1, famDet_one, Equiv.Perm.sign_symm, mul_one]

/-- One order of the bases is enough. -/
theorem hasInvTorsion_of_equiv {d₀ : (μ → A) →ₗ[A] ι → A} {d₁ : (ι → A) →ₗ[A] κ → A}
    {lam : (ι → A) →ₗ[A] A} {phi : (κ → A) →ₗ[A] A} {c t : A} (e : ι ⊕ Unit ≃ κ ⊕ μ ⊕ Unit) {s : ℤˣ}
    (h : ∀ (pi : (ι → A) →ₗ[A] μ → A) (u : κ → A),
      c * LinearMap.det (LinearMap.funLeft A A e ∘ₗ torsionMap d₁ lam pi u) =
        ((s : ℤ) : A) * t * LinearMap.det (pi ∘ₗ d₀) * phi u) :
    HasInvTorsion d₀ d₁ lam phi c t := by
  intro e'
  refine ⟨Equiv.Perm.sign (e'.trans e.symm) * s, fun pi u => ?_⟩
  have h1 : LinearMap.funLeft A A e' = LinearMap.funLeft A A (e'.trans e.symm : Equiv.Perm _) ∘ₗ
      LinearMap.funLeft A A e := by
    ext f i; simp [LinearMap.funLeft_apply]
  rw [h1, LinearMap.comp_assoc, LinearMap.det_comp, det_funLeft]
  push_cast
  linear_combination ((Equiv.Perm.sign (e'.trans e.symm) : ℤ) : A) * h pi u

end OneLoopTorsion
