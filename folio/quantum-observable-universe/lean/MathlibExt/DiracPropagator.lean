import Mathlib.Algebra.Group.Commute.Units
import Mathlib.Algebra.Ring.Commute
import Mathlib.CategoryTheory.Preadditive.Biproducts
import MathlibExt.CategoryTheory.OddDirac

/-!
# The Dirac propagator from the square of the Dirac operator

Ring level, no field, no fractions, no analysis. A propagator of `D + m` is built from an
inverse of its "square", so the corpus gets an electron propagator from the Green function of a
Laplacian (`oddDirac_sq`: the square of the odd Dirac operator is a Laplacian).

* `mul_add_sub_of_commute`: if `D` and `m` commute, `(D + m)(D − m) = D² − m²`.
* `propagator_mul`, `mul_propagator`: if `u` is a unit with `↑u = D² − m²`, then
  `S = (D − m)·u⁻¹` is a two-sided inverse of `D + m` (the Lorentzian form).
* `odd_mass_sq`: if `D γ + γ D = 0`, `γ² = 1` and `m` commutes with `D` and `γ`, then
  `(D + mγ)² = D² + m²` (the cross terms cancel because `D` is odd).
* `oddPropagator_mul`, `mul_oddPropagator`: if `u` is a unit with `↑u = D² + m²`, then
  `(D + mγ)·u⁻¹` is a two-sided inverse of `D + mγ` (the Euclidean form: an inverse of the
  massive Laplacian `D² + m²` gives the Dirac propagator; its existence is assumed, not proved).
* `grading_sq`, `oddDirac_massive_sq`: the categorical instance on the odd Dirac
  operator of `MathlibExt.OddDirac`, where `D² = Δ₀ ⊕ Δ₁`.

## References

- [bjorkendrell1964] Bjorken and Drell, *Relativistic Quantum Mechanics*, §6 (the propagator
  `(p̸ + m)/(p² − m²)`).
- [connes1994] Connes, *Noncommutative Geometry* (odd operators on `ℤ/2`-graded spaces).
-/

set_option autoImplicit false

namespace MathlibExt.DiracPropagator

section RingLevel

variable {R : Type*} [Ring R]

/-- `(D + m)(D − m) = D² − m²` when `D` and `m` commute. -/
theorem mul_add_sub_of_commute {D m : R} (h : Commute D m) :
    (D + m) * (D - m) = D * D - m * m := by
  rw [add_mul, mul_sub, mul_sub, h.eq]; abel

/-- `(D − m)(D + m) = D² − m²` when `D` and `m` commute. -/
theorem mul_sub_add_of_commute {D m : R} (h : Commute D m) :
    (D - m) * (D + m) = D * D - m * m := by
  rw [sub_mul, mul_add, mul_add, h.eq]; abel

/-- **The propagator** `S = (D − m)·u⁻¹`, for a unit `u` standing for `D² − m²`. -/
def propagator (D m : R) (u : Rˣ) : R := (D - m) * ↑u⁻¹

/-- `D` commutes with any inverse of `D² − m²` when `D` and `m` commute. -/
theorem commute_inv {D m : R} (h : Commute D m) (u : Rˣ) (hu : (u : R) = D * D - m * m) :
    Commute D (↑u⁻¹ : R) := by
  have hDu : Commute D (u : R) := by
    rw [hu]; exact ((Commute.refl D).mul_right (Commute.refl D)).sub_right (h.mul_right h)
  exact hDu.units_inv_right

/-- **`S` is a right inverse of `D + m`.** -/
theorem mul_propagator {D m : R} (h : Commute D m) (u : Rˣ) (hu : (u : R) = D * D - m * m) :
    (D + m) * propagator D m u = 1 := by
  rw [propagator, ← mul_assoc, mul_add_sub_of_commute h, ← hu, Units.mul_inv]

/-- **`S` is a left inverse of `D + m`.** -/
theorem propagator_mul {D m : R} (h : Commute D m) (u : Rˣ) (hu : (u : R) = D * D - m * m) :
    propagator D m u * (D + m) = 1 := by
  have hD : Commute (D + m) (↑u⁻¹ : R) := by
    have hm : Commute m (↑u⁻¹ : R) := by
      have hmu : Commute m (u : R) := by
        rw [hu]; exact (h.symm.mul_right h.symm).sub_right ((Commute.refl m).mul_right (Commute.refl m))
      exact hmu.units_inv_right
    exact (commute_inv h u hu).add_left hm
  rw [propagator, mul_assoc, ← hD.eq, ← mul_assoc, mul_sub_add_of_commute h, ← hu, Units.mul_inv]

/-- **Odd mass term.** If `D` anticommutes with `γ`, `γ² = 1`, and `m` commutes with `D` and `γ`,
then `(D + mγ)² = D² + m²`. -/
theorem odd_mass_sq {D γ m : R} (hodd : D * γ + γ * D = 0) (hγ : γ * γ = 1)
    (hmD : Commute m D) (hmγ : Commute m γ) :
    (D + m * γ) * (D + m * γ) = D * D + m * m := by
  have e1 : D * (m * γ) = m * (D * γ) := by rw [← mul_assoc, ← hmD.eq, mul_assoc]
  have e2 : m * γ * D = m * (γ * D) := mul_assoc _ _ _
  have e3 : m * γ * (m * γ) = m * m := by
    rw [mul_assoc, ← mul_assoc γ m γ, ← hmγ.eq, mul_assoc, hγ, mul_one]
  rw [add_mul, mul_add, mul_add, e1, e2, e3, add_assoc, ← add_assoc (m * (D * γ)),
    ← mul_add, hodd, mul_zero, zero_add]

/-- **The Euclidean propagator** `(D + mγ)·u⁻¹`, for a unit `u` standing for `D² + m²`. -/
def oddPropagator (D γ m : R) (u : Rˣ) : R := (D + m * γ) * ↑u⁻¹

/-- **Right inverse.** -/
theorem mul_oddPropagator {D γ m : R} (hodd : D * γ + γ * D = 0) (hγ : γ * γ = 1)
    (hmD : Commute m D) (hmγ : Commute m γ) (u : Rˣ) (hu : (u : R) = D * D + m * m) :
    (D + m * γ) * oddPropagator D γ m u = 1 := by
  rw [oddPropagator, ← mul_assoc, odd_mass_sq hodd hγ hmD hmγ, ← hu, Units.mul_inv]

/-- **Left inverse.** `D + mγ` commutes with its own square, hence with `u⁻¹`. -/
theorem oddPropagator_mul {D γ m : R} (hodd : D * γ + γ * D = 0) (hγ : γ * γ = 1)
    (hmD : Commute m D) (hmγ : Commute m γ) (u : Rˣ) (hu : (u : R) = D * D + m * m) :
    oddPropagator D γ m u * (D + m * γ) = 1 := by
  have hsq : (u : R) = (D + m * γ) * (D + m * γ) := by rw [hu, odd_mass_sq hodd hγ hmD hmγ]
  have hc : Commute (D + m * γ) (u : R) := by
    rw [hsq]; exact (Commute.refl _).mul_right (Commute.refl _)
  rw [oddPropagator, mul_assoc, ← hc.units_inv_right.eq, ← mul_assoc, ← hsq, Units.mul_inv]

/-- **Propagator, both sides** (Lorentzian form): `S = (D − m)(D² − m²)⁻¹` is a two-sided
inverse of `D + m` whenever `D` and `m` commute. -/
theorem propagator_two_sided {D m : R} (h : Commute D m) (u : Rˣ)
    (hu : (u : R) = D * D - m * m) :
    (D + m) * propagator D m u = 1 ∧ propagator D m u * (D + m) = 1 :=
  ⟨mul_propagator h u hu, propagator_mul h u hu⟩

/-- **Propagator, both sides** (odd-mass form): `(D + mγ)(D² + m²)⁻¹` is a two-sided inverse of
`D + mγ`. -/
theorem oddPropagator_two_sided {D γ m : R} (hodd : D * γ + γ * D = 0) (hγ : γ * γ = 1)
    (hmD : Commute m D) (hmγ : Commute m γ) (u : Rˣ) (hu : (u : R) = D * D + m * m) :
    (D + m * γ) * oddPropagator D γ m u = 1 ∧ oddPropagator D γ m u * (D + m * γ) = 1 :=
  ⟨mul_oddPropagator hodd hγ hmD hmγ u hu, oddPropagator_mul hodd hγ hmD hmγ u hu⟩

end RingLevel

section Categorical

open CategoryTheory CategoryTheory.Limits MathlibExt.OddDirac

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C]

/-- The grading squares to the identity on a total bicone. -/
theorem grading_sq {V₀ V₁ : C} (b : BinaryBicone V₀ V₁)
    (htot : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) :
    grading b ≫ grading b = 𝟙 b.pt := by
  rw [← htot]
  simp only [grading, Preadditive.sub_comp, Preadditive.comp_sub, Category.assoc,
    BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, BinaryBicone.inl_fst_assoc,
    BinaryBicone.inl_snd_assoc, Limits.zero_comp, Limits.comp_zero]
  abel

/-- **Massive odd Dirac square.** For the odd Dirac operator `D` of an odd pair on a total bicone,
and a mass endomorphism `m` commuting with `D` and with the grading `γ`,
`(D + γ m)² = D² + m²` in composition order, with `D² = Δ₀ ⊕ Δ₁` by `oddDirac_sq`. -/
theorem oddDirac_massive_sq {V₀ V₁ : C} (b : BinaryBicone V₀ V₁)
    (htot : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀)
    (m : b.pt ⟶ b.pt) (hmD : m ≫ oddDirac b xPlus xMinus = oddDirac b xPlus xMinus ≫ m)
    (hmγ : m ≫ grading b = grading b ≫ m) :
    (oddDirac b xPlus xMinus + grading b ≫ m) ≫ (oddDirac b xPlus xMinus + grading b ≫ m) =
      oddDirac b xPlus xMinus ≫ oddDirac b xPlus xMinus + m ≫ m := by
  -- transport to the ring `End b.pt`, where `f * g = g ≫ f`
  have h := odd_mass_sq (R := End b.pt) (D := End.of (oddDirac b xPlus xMinus))
    (γ := End.of (grading b)) (m := End.of m)
    (by
      apply End.ext
      change grading b ≫ oddDirac b xPlus xMinus + oddDirac b xPlus xMinus ≫ grading b = 0
      rw [add_comm]; exact oddDirac_anticomm_grading b xPlus xMinus)
    (End.ext (grading_sq b htot)) (End.ext hmD.symm) (End.ext hmγ.symm)
  exact congrArg End.asHom h

end Categorical

/-- The odd-mass propagator, stated with an inverse `G` instead of a unit. -/
theorem odd_mass_propagator {R : Type*} [Ring R] (D γ m : R) (hγ : γ * γ = 1)
    (hodd : D * γ + γ * D = 0) (hD : m * D = D * m) (hm : m * γ = γ * m) :
    (D + m * γ) * (D + m * γ) = D * D + m * m ∧
      ∀ G : R, (D * D + m * m) * G = 1 → G * (D * D + m * m) = 1 →
        (D + m * γ) * ((D + m * γ) * G) = 1 ∧ (D + m * γ) * G * (D + m * γ) = 1 :=
  ⟨odd_mass_sq hodd hγ hD hm, fun G h1 h2 =>
    oddPropagator_two_sided hodd hγ hD hm ⟨_, G, h1, h2⟩ rfl⟩

open CategoryTheory CategoryTheory.Limits MathlibExt.OddDirac in
/-- **The Dirac propagator from the square of the Dirac operator.**
1. If `D m = m D` and `G` is a two-sided inverse of `D² - m²`, then `(D - m) G` is a two-sided
   inverse of `D + m`.
2. If `γ² = 1`, `D γ + γ D = 0` and `m` commutes with `D` and `γ`, then `(D + m γ)² = D² + m²`, and
   for a two-sided inverse `G` of `D² + m²`, `(D + m γ) G` is a two-sided inverse of `D + m γ`.
3. The odd Dirac operator `D` of an odd pair on a biproduct, with its grading `γ`, satisfies the
   hypotheses `γ² = 1` and `D γ + γ D = 0` of part 2 in the endomorphism ring, and
   `D² = Δ₀ ⊕ Δ₁`. So for a mass `m` commuting with `D` and `γ` and a two-sided inverse `G` of
   `(Δ₀ ⊕ Δ₁) + m²`, `(D + m γ) G` is a two-sided inverse of `D + m γ`. -/
theorem dirac_propagator :
    (∀ {R : Type*} [Ring R] (D m G : R), D * m = m * D →
      (D * D - m * m) * G = 1 → G * (D * D - m * m) = 1 →
      (D + m) * ((D - m) * G) = 1 ∧ (D - m) * G * (D + m) = 1) ∧
    (∀ {R : Type*} [Ring R] (D γ m : R), γ * γ = 1 → D * γ + γ * D = 0 → m * D = D * m →
      m * γ = γ * m → (D + m * γ) * (D + m * γ) = D * D + m * m ∧
      ∀ G : R, (D * D + m * m) * G = 1 → G * (D * D + m * m) = 1 →
        (D + m * γ) * ((D + m * γ) * G) = 1 ∧ (D + m * γ) * G * (D + m * γ) = 1) ∧
    ∀ {C : Type*} [Category C] [Preadditive C] {V₀ V₁ : C} (b : BinaryBicone V₀ V₁),
      b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt → ∀ (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀),
      let D : End b.pt := End.of (oddDirac b xPlus xMinus)
      let γ : End b.pt := End.of (grading b)
      let Δ : End b.pt := End.of (b.fst ≫ (xPlus ≫ xMinus) ≫ b.inl + b.snd ≫ (xMinus ≫ xPlus) ≫ b.inr)
      γ * γ = 1 ∧ D * γ + γ * D = 0 ∧ D * D = Δ ∧
      ∀ m : End b.pt, m * D = D * m → m * γ = γ * m →
        (D + m * γ) * (D + m * γ) = Δ + m * m ∧
        ∀ G : End b.pt, (Δ + m * m) * G = 1 → G * (Δ + m * m) = 1 →
          (D + m * γ) * ((D + m * γ) * G) = 1 ∧ (D + m * γ) * G * (D + m * γ) = 1 := by
  refine ⟨fun D m G h h1 h2 => propagator_two_sided h ⟨_, G, h1, h2⟩ rfl,
    fun D γ m => odd_mass_propagator D γ m, ?_⟩
  intro C _ _ V₀ V₁ b htot xPlus xMinus D γ Δ
  have hγ : γ * γ = 1 := End.ext (grading_sq b htot)
  have hodd : D * γ + γ * D = 0 := by
    apply End.ext
    change grading b ≫ oddDirac b xPlus xMinus + oddDirac b xPlus xMinus ≫ grading b = 0
    rw [add_comm]; exact oddDirac_anticomm_grading b xPlus xMinus
  have hD : D * D = Δ := End.ext (oddDirac_sq b xPlus xMinus)
  refine ⟨hγ, hodd, hD, fun m h1 h2 => ?_⟩
  rw [← hD]
  exact odd_mass_propagator D γ m hγ hodd h1 h2

end MathlibExt.DiracPropagator
