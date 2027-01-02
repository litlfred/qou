import QOU.Nuclear.QuartetK4Share

/-!
# The radius law of a folded density

Folding two densities gives the density of a sum of two uncorrelated displacements. A density is read
only through an expectation `E`, an additive map from a commutative ring `S` of observables to `R`.

* `fold_sq`: second moments add when the displacements are uncorrelated and the second is centred.
* `radius_sq_sub_core`: a core of equivalent uniform radius `cf · ρ_A`, with `ρ_A³ = A`, folded with one
  profile `y` has radius coefficient `c_A` with `3 (c_A² - cf²) ρ_A² = 5 E(|y|²)`. The right side does not
  depend on `A`.
* `lawH_of_fold`: so fixing the value at `A = 3` gives `CoulombRadiusLawH`.
* `agree_once`: a law with a linear skin, `c = cf + s u` with `s ≠ 0`, agrees with `c² = cf² + K u²` at no
  more than one nonzero `u`.
* `folded_density_radius_law`: the three together.

No measured value enters. Beans qou-h1e0 and qou-djv9.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FoldedSecondMoment

open QOU.Nuclear.QuartetK4Share

section Ring

variable {R S : Type*} [CommRing R] [CommRing S]

/-- The square of the length of a displacement. -/
def sq (x : Fin 3 → S) : S := ∑ i, x i ^ 2

/-- Second moments add when two displacements are added that are uncorrelated and of which the second is
centred. -/
theorem fold_sq {E : S →+ R} {x y : Fin 3 → S} (hi : ∀ i, E (x i * y i) = E (x i) * E (y i))
    (hc : ∀ i, E (y i) = 0) : E (sq (x + y)) = E (sq x) + E (sq y) := by
  have h (i : Fin 3) : E ((x + y) i ^ 2) = E (x i ^ 2) + E (y i ^ 2) := by
    have e : (x + y) i ^ 2 = x i ^ 2 + (x i * y i + x i * y i) + y i ^ 2 := by
      simp only [Pi.add_apply]; ring
    rw [e]; simp [hi, hc]
  simp only [sq, map_sum, h, Finset.sum_add_distrib]

/-- The radius coefficient of the folded density: its excess over the core does not depend on `A`. -/
theorem radius_sq_sub_core {E : S →+ R} {x y : Fin 3 → S} {c cf ρ : R}
    (hi : ∀ i, E (x i * y i) = E (x i) * E (y i)) (hc : ∀ i, E (y i) = 0)
    (h_core : 5 * E (sq x) = 3 * (cf * ρ) ^ 2) (h_fold : 5 * E (sq (x + y)) = 3 * (c * ρ) ^ 2) :
    3 * ((c ^ 2 - cf ^ 2) * ρ ^ 2) = 5 * E (sq y) := by
  rw [fold_sq hi hc] at h_fold
  linear_combination h_core - h_fold

end Ring

section Domain

variable {R S : Type*} [CommRing R] [IsDomain R] [CharZero R] [CommRing S]

/-- Fixing the value of the folded law at `A = 3` gives law H. -/
theorem lawH_of_fold {E : S →+ R} {x : ℕ → Fin 3 → S} {y : Fin 3 → S}
    {c ρ : ℕ → R} {cf Q t : R} (hρ : ∀ A, 1 ≤ A → ρ A ^ 3 = A)
    (hi : ∀ A i, E (x A i * y i) = E (x A i) * E (y i)) (hc : ∀ i, E (y i) = 0)
    (h_core : ∀ A, 5 * E (sq (x A)) = 3 * (cf * ρ A) ^ 2)
    (h_fold : ∀ A, 5 * E (sq (x A + y)) = 3 * (c A * ρ A) ^ 2) (h3 : c 3 ^ 2 = Q)
    {A : ℕ} (hA : 1 ≤ A) (ht : t * ρ A ^ 2 = ρ 3 ^ 2) :
    CoulombRadiusLawH (A : R) t (c A) cf Q := by
  have hA0 : (A : R) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have hρ0 : ρ A ^ 2 ≠ 0 := pow_ne_zero 2 fun h => hA0 (by rw [← hρ A hA, h]; ring)
  have h3' : ρ 3 ^ 3 = 3 := by simpa using hρ 3 (by norm_num)
  have e1 := radius_sq_sub_core (hi A) hc (h_core A) (h_fold A)
  have e2 := radius_sq_sub_core (hi 3) hc (h_core 3) (h_fold 3)
  refine ⟨?_, ?_⟩
  · have : t ^ 3 * (ρ A ^ 3) ^ 2 = (ρ 3 ^ 3) ^ 2 := by
      linear_combination ((t * ρ A ^ 2) ^ 2 + t * ρ A ^ 2 * ρ 3 ^ 2 + (ρ 3 ^ 2) ^ 2) * ht
    rw [hρ A hA, h3'] at this
    rw [this]; norm_num
  · have h : (3 * ρ A ^ 2) * (c A ^ 2 - (cf ^ 2 + (Q - cf ^ 2) * t)) = 0 := by
      rw [← h3]; linear_combination e1 - e2 - 3 * (c 3 ^ 2 - cf ^ 2) * ht
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (mul_ne_zero (Nat.cast_ne_zero.2 three_ne_zero) hρ0))

omit [CharZero R] in
/-- A linear skin and a folded profile agree at no more than one nonzero `u`. -/
theorem agree_once {cf s K u u' : R} (h2 : (2 : R) ≠ 0) (hcf : cf ≠ 0) (hs : s ≠ 0)
    (hu : u ≠ 0) (hu' : u' ≠ 0) (h : (cf + s * u) ^ 2 = cf ^ 2 + K * u ^ 2)
    (h' : (cf + s * u') ^ 2 = cf ^ 2 + K * u' ^ 2) : u = u' := by
  have e : 2 * cf * s = (K - s ^ 2) * u := mul_left_cancel₀ hu (by linear_combination h)
  have e' : 2 * cf * s = (K - s ^ 2) * u' := mul_left_cancel₀ hu' (by linear_combination h')
  have hK : K - s ^ 2 ≠ 0 := fun h0 => by
    rw [h0, zero_mul] at e
    exact mul_ne_zero (mul_ne_zero h2 hcf) hs e
  exact mul_left_cancel₀ hK (e.symm.trans e')

/-- **The radius law of a folded density.** Cores of equivalent uniform radius `cf · A^{1/3}` folded with
one centred profile `y`: the second moments add, the radius coefficient obeys law H once its value at
`A = 3` is fixed, and a law with a linear skin agrees with it at no more than one mass number. -/
theorem folded_density_radius_law {E : S →+ R} {x : ℕ → Fin 3 → S}
    {y : Fin 3 → S} {c ρ : ℕ → R} {cf : R}
    (hρ : ∀ A, 1 ≤ A → ρ A ^ 3 = A)
    (hi : ∀ A i, E (x A i * y i) = E (x A i) * E (y i)) (hc : ∀ i, E (y i) = 0)
    (h_core : ∀ A, 5 * E (sq (x A)) = 3 * (cf * ρ A) ^ 2)
    (h_fold : ∀ A, 5 * E (sq (x A + y)) = 3 * (c A * ρ A) ^ 2) :
    (∀ A, 3 * ((c A ^ 2 - cf ^ 2) * ρ A ^ 2) = 5 * E (sq y)) ∧
    (∀ A, 1 ≤ A → ∀ t, t * ρ A ^ 2 = ρ 3 ^ 2 → CoulombRadiusLawH (A : R) t (c A) cf (c 3 ^ 2)) ∧
    (∀ s, cf ≠ 0 → s ≠ 0 → ∀ A B, 1 ≤ A → 1 ≤ B → ∀ u v, u * ρ A = 1 → v * ρ B = 1 →
      c A = cf + s * u → c B = cf + s * v → A = B) := by
  have h1 A := radius_sq_sub_core (hi A) hc (h_core A) (h_fold A)
  refine ⟨h1, fun A hA t ht => lawH_of_fold hρ hi hc h_core h_fold rfl hA ht, ?_⟩
  intro s hcf hs A B hA hB u v hu hv ha hb
  have hu0 : u ≠ 0 := left_ne_zero_of_mul_eq_one hu
  have hv0 : v ≠ 0 := left_ne_zero_of_mul_eq_one hv
  -- both mass numbers give the same excess `K`
  have k1 : c A ^ 2 - cf ^ 2 = (c A ^ 2 - cf ^ 2) * ρ A ^ 2 * u ^ 2 := by
    linear_combination (-(c A ^ 2 - cf ^ 2) * (u * ρ A + 1)) * hu
  have k2 : c B ^ 2 - cf ^ 2 = (c A ^ 2 - cf ^ 2) * ρ A ^ 2 * v ^ 2 := by
    have : (c B ^ 2 - cf ^ 2) * ρ B ^ 2 = (c A ^ 2 - cf ^ 2) * ρ A ^ 2 :=
      mul_left_cancel₀ (Nat.cast_ne_zero.2 three_ne_zero) ((h1 B).trans (h1 A).symm)
    rw [← this]
    linear_combination (-(c B ^ 2 - cf ^ 2) * (v * ρ B + 1)) * hv
  have huv : u = v := agree_once (K := (c A ^ 2 - cf ^ 2) * ρ A ^ 2) two_ne_zero hcf hs hu0 hv0
    (by rw [← ha]; linear_combination k1) (by rw [← hb]; linear_combination k2)
  have hρρ : ρ A = ρ B := mul_left_cancel₀ hu0 (by rw [hu, huv, hv])
  have : (A : R) = B := by rw [← hρ A hA, ← hρ B hB, hρρ]
  exact_mod_cast this

end Domain

end QOU.Nuclear.FoldedSecondMoment
