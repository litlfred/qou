import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
import QOU.BringsSurface.ColourTubeGalois
import QOU.MathlibExt.AlternantDvd

/-!
# The Vandermonde of the colour-sheet velocities

* `signType_iff`: over a domain of characteristic zero, the polynomials in three variables on
  which every permutation of the variables acts by its sign are the multiples `V · g` of the
  Vandermonde `V` by a symmetric polynomial `g`.
* `baryon_integrand`: this, the formula of `ColourTubeVelocity` for the Vandermonde of the
  velocities, and the Galois group of `ColourTubeGalois`, in one statement.

Ref: [macdonald1995] I.3, the quotient of an alternating polynomial by the Vandermonde.
-/

namespace QOU.BringsSurface.BaryonIntegrand

open MvPolynomial ColourTubeVelocity ColourTubeGalois

variable {R : Type*} [CommRing R]

/-- The Vandermonde of the three variables. -/
noncomputable def vdm (R : Type*) [CommRing R] : MvPolynomial (Fin 3) R := V (X 0) (X 1) (X 2)

theorem vdm_eq_prod :
    vdm R = ∏ i : Fin 3, ∏ j ∈ Finset.Ioi i, (X j - X i : MvPolynomial (Fin 3) R) := by
  have h0 : Finset.Ioi (0 : Fin 3) = {1, 2} := by decide
  have h1 : Finset.Ioi (1 : Fin 3) = {2} := by decide
  have h2 : Finset.Ioi (2 : Fin 3) = ∅ := by decide
  rw [Fin.prod_univ_three, h0, h1, h2, Finset.prod_pair (by decide), Finset.prod_singleton,
    Finset.prod_empty, mul_one]
  rfl

/-- Every permutation of the variables acts on the Vandermonde by its sign. -/
theorem rename_vdm (σ : Equiv.Perm (Fin 3)) :
    rename σ (vdm R) = ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin 3) R) * vdm R := by
  have key : ∀ σ : Equiv.Perm (Fin 3),
      (σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = 2 ∧ (Equiv.Perm.sign σ : ℤ) = 1) ∨
      (σ 0 = 1 ∧ σ 1 = 2 ∧ σ 2 = 0 ∧ (Equiv.Perm.sign σ : ℤ) = 1) ∨
      (σ 0 = 2 ∧ σ 1 = 0 ∧ σ 2 = 1 ∧ (Equiv.Perm.sign σ : ℤ) = 1) ∨
      (σ 0 = 1 ∧ σ 1 = 0 ∧ σ 2 = 2 ∧ (Equiv.Perm.sign σ : ℤ) = -1) ∨
      (σ 0 = 2 ∧ σ 1 = 1 ∧ σ 2 = 0 ∧ (Equiv.Perm.sign σ : ℤ) = -1) ∨
      (σ 0 = 0 ∧ σ 1 = 2 ∧ σ 2 = 1 ∧ (Equiv.Perm.sign σ : ℤ) = -1) := by decide
  rcases key σ with h | h | h | h | h | h <;> obtain ⟨h0, h1, h2, hs⟩ := h <;>
    · simp only [vdm, V, map_mul, map_sub, rename_X, h0, h1, h2, hs, Int.cast_one, Int.cast_neg]
      ring

/-- **The polynomials of sign type are the symmetric multiples of the Vandermonde.** -/
theorem signType_iff [IsDomain R] [CharZero R] (f : MvPolynomial (Fin 3) R) :
    (∀ σ : Equiv.Perm (Fin 3),
      rename σ f = ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin 3) R) * f) ↔
    ∃ g : MvPolynomial (Fin 3) R, g.IsSymmetric ∧ f = vdm R * g := by
  constructor
  · intro hf
    obtain ⟨g, hg⟩ : vdm R ∣ f := by
      rw [vdm_eq_prod]
      refine AlternantDvd.vandermonde_dvd_of_swap_eq_neg f fun i j hij => ?_
      rw [hf, Equiv.Perm.sign_swap hij]; simp
    refine ⟨g, fun σ => ?_, hg⟩
    have hV : vdm R ≠ 0 := by
      rw [vdm_eq_prod]
      refine Finset.prod_ne_zero_iff.mpr fun i _ => Finset.prod_ne_zero_iff.mpr fun j hj => ?_
      exact sub_ne_zero.mpr fun h => (ne_of_gt (Finset.mem_Ioi.mp hj)) (X_injective h)
    have h1 := hf σ
    rw [hg, map_mul, rename_vdm, mul_assoc] at h1
    have hs : ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin 3) R) ≠ 0 := by
      rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h <;> simp [h]
    exact mul_left_cancel₀ hV (mul_left_cancel₀ hs h1)
  · rintro ⟨g, hg, rfl⟩ σ
    rw [map_mul, rename_vdm, hg σ, mul_assoc]

/-- **The Vandermonde of the colour-sheet velocities.** (1) Over a domain of characteristic zero
the sign-type polynomials in three variables are the symmetric multiples of the Vandermonde.
(2) In any commutative ring with a derivation `δ` and `δ z = 1`, if `a, b, c` are the roots of
the colour tube cubic at `z`, then `V(a,b,c)² = -E(z)` and
`E(z)² · V(δa, δb, δc) = s(z) · V(a, b, c)`. (3) Over `K(z)`, `K` a unique factorisation
domain of characteristic zero, the Galois group of the cubic is the full symmetric group of its
three roots. -/
theorem baryon_integrand :
    (∀ (R : Type*) [CommRing R] [IsDomain R] [CharZero R] (f : MvPolynomial (Fin 3) R),
      (∀ σ : Equiv.Perm (Fin 3),
        rename σ f = ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin 3) R) * f) ↔
      ∃ g : MvPolynomial (Fin 3) R, g.IsSymmetric ∧ f = vdm R * g) ∧
    (∀ (S : Type*) [CommRing S] (δ : Derivation ℤ S S) (z a b c : S), δ z = 1 →
      IsRoots z a b c →
      V a b c ^ 2 = -E z ∧ E z ^ 2 * V (δ a) (δ b) (δ c) = s z * V a b c) ∧
    (∀ (K : Type*) [CommRing K] [IsDomain K] [UniqueFactorizationMonoid K] [CharZero K],
      Nat.card ((P K).rootSet (P K).SplittingField) = 3 ∧
      Function.Bijective (Polynomial.Gal.galActionHom (P K) (P K).SplittingField)) :=
  ⟨fun _ _ _ _ f => signType_iff f,
    fun _ _ δ _ _ _ _ hz h => ⟨h.vandermonde_sq, h.velocity_vandermonde δ hz⟩,
    fun _ _ _ _ _ => galois_full⟩

end QOU.BringsSurface.BaryonIntegrand
