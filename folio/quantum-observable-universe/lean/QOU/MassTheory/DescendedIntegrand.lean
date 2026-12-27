import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# When the descended mass integrand is the mass integrand of the descended cycle

Bean `qou-y6b1`. `lem:topological-mass-cat-descended` assumes (D): descending the mass integrand of a cycle
`ϱ` from the level `B = A_{n+1}` gives the mass integrand of a cycle `ϱ₀` at the level `A = A_n`. The
ascent is a ring homomorphism `ℓ : A → B`, and the retraction `r : B → A` has `r (ℓ x) = x`. By
`MassTraceIdentity.massIntegrand_eq_leftMul_density` the integrand of a cycle, as an endomorphism, is
left multiplication by `u ϱ`, with `u` the density. The descended endomorphism is `x ↦ r (u ϱ ℓ(x))`.

1. `descent_iff`: it is left multiplication by some `y₀` exactly when `y₀ = r y` and `r (y ℓ(x)) = r(y) x`
   for all `x`, with `y = u ϱ`.
2. `descent_iff_density`: in the tower of the paper `r` is a ring homomorphism. With `ϱ₀ = r ϱ`, (D) holds
   for every cycle **exactly when `r u = u₀`**. `descent_of_counit`: this is so when both forms are
   counits, since then `u = 1` and `u₀ = 1`.
   For the Hopf comultiplication and an invariant integral, (D) for every cycle says that the upper
   integral is the lower one after `r` (`descent_haar_iff`, `descent_haar_form`). That is then no Frobenius
   form, unless `r` is injective (`descended_form_degenerate`).
3. `no_dual_basis_polynomial`: a polynomial ring has no Frobenius form. A level of the tower is a
   polynomial ring over the level below when the differentials are free of rank one. There the integrand
   at the upper level does not exist.
4. `trace_eq_iff`: the trace of the integrand is `J(y c)`, `c` the Casimir element, and the mass is
   `J y`. They agree up to a factor `k` for all cycles exactly when `c = k`.
5. `dual_trace`, `dual_mass_not_trace`, `dual_trace_not_mass`: on the dual numbers, with a Frobenius form,
   neither of the two determines the other.
-/

set_option autoImplicit false

namespace QOU.MassTheory.DescendedIntegrand

section Descent

variable {A B : Type*} [Ring A] [Ring B]

/-- **The descended left multiplication.** -/
theorem descent_iff (l : A →+* B) (r : B → A) (y : B) (y₀ : A) :
    (∀ x, r (y * l x) = y₀ * x) ↔ y₀ = r y ∧ ∀ x, r (y * l x) = r y * x := by
  constructor
  · intro h
    have e : y₀ = r y := by simpa using (h 1).symm
    exact ⟨e, fun x => by rw [h x, e]⟩
  · rintro ⟨e, h⟩ x
    rw [h x, e]

/-- **(D) for every cycle, when the retraction is a ring homomorphism.** The densities must agree. -/
theorem descent_iff_density (l : A →+* B) (r : B →+* A) (h : ∀ x, r (l x) = x) (u : B) (u₀ : A) :
    (∀ (p : B) (x : A), r (u * p * l x) = u₀ * r p * x) ↔ r u = u₀ := by
  constructor
  · intro d
    simpa using d 1 1
  · rintro rfl p x
    rw [map_mul, map_mul, h]

/-- **(D) holds when both Frobenius forms are counits.** -/
theorem descent_of_counit (l : A →+* B) (r : B →+* A) (h : ∀ x, r (l x) = x) (p : B) (x : A) :
    r (1 * p * l x) = 1 * r p * x :=
  (descent_iff_density l r h 1 1).mpr (map_one r) p x

/-- For the Hopf comultiplication and an invariant integral the integrand sends every `z` to `J z`, times
the unit. Then (D) says that the two integrals agree through the retraction. -/
theorem descent_haar_iff {R : Type*} (l : A →+* B) (r : B → A) (e : R → A) (e' : R → B)
    (he : Function.Injective e) (hr : ∀ c, r (e' c) = e c) (J : B → R) (J₀ : A → R) (p : B) (p₀ : A) :
    (∀ x, r (e' (J (p * l x))) = e (J₀ (p₀ * x))) ↔ ∀ x, J (p * l x) = J₀ (p₀ * x) := by
  simp only [hr, he.eq_iff]

/-- For `ϱ₀ = r ϱ` and every cycle, this asks that the upper integral is the lower one after `r`. -/
theorem descent_haar_form {R : Type*} (l : A →+* B) (r : B →+* A) (h : ∀ x, r (l x) = x) (J : B → R)
    (J₀ : A → R) : (∀ p x, J (p * l x) = J₀ (r p * x)) ↔ ∀ p, J p = J₀ (r p) := by
  constructor
  · intro d p
    simpa using d p 1
  · intro d p x
    rw [d, map_mul, h]

/-- Such an integral is no Frobenius form if `r` kills something: it vanishes on all multiples of it. -/
theorem descended_form_degenerate {R : Type*} (r : B →+* A) (J : B → R) (J₀ : A → R)
    (h : ∀ p, J p = J₀ (r p)) {b : B} (hb : r b = 0) (y : B) : J (y * b) = J₀ 0 := by
  rw [h, map_mul, hb, mul_zero]

end Descent

/-! ### The upper level of the tower -/

open Polynomial in
/-- **A polynomial ring has no Frobenius form.** A form `J` with a finite dual basis `e i`, `f i` would write
every `x` as `∑ i, J (f i x) e i`. All degrees would then be bounded. No property of `J` is used. -/
theorem no_dual_basis_polynomial {A ι : Type*} [CommRing A] [Nontrivial A] (s : Finset ι)
    (e f : ι → A[X]) (J : A[X] → A) : ¬ ∀ x, x = ∑ i ∈ s, C (J (f i * x)) * e i := by
  intro h
  have b : ∀ x : A[X], x.natDegree ≤ s.sup fun i => (e i).natDegree := fun x => by
    rw [h x]
    refine natDegree_sum_le_of_forall_le _ _ fun i hi => ?_
    exact (natDegree_C_mul_le _ _).trans (Finset.le_sup (f := fun i => (e i).natDegree) hi)
  have := b (X ^ ((s.sup fun i => (e i).natDegree) + 1))
  rw [natDegree_X_pow] at this
  omega

/-! ### The trace and the mass -/

section Trace

variable {A R ι : Type*} [CommRing A] [CommRing R]

/-- The trace of the multiplication by `y`, from a dual basis, is `J (y c)` with `c = ∑ i, f i * e i`. -/
theorem trace_eq_casimir (J : A →+ R) (s : Finset ι) (e f : ι → A) (y : A) :
    ∑ i ∈ s, J (f i * (y * e i)) = J (y * ∑ i ∈ s, f i * e i) := by
  rw [Finset.mul_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ => congrArg J (by ring)

/-- **The trace is the mass, up to a factor `k`, for all cycles exactly when the Casimir element is `k`.** -/
theorem trace_eq_iff (J : A →+ R) (hJ : ∀ a, (∀ y, J (y * a) = 0) → a = 0) (c k : A) :
    (∀ y, J (y * c) = J (y * k)) ↔ c = k := by
  constructor
  · intro h
    refine sub_eq_zero.mp (hJ _ fun y => ?_)
    rw [mul_sub, map_sub, h, sub_self]
  · rintro rfl y
    rfl

end Trace

section Dual

open DualNumber TrivSqZeroExt

variable {R : Type*} [CommRing R]

/-- The part in `ε` is a Frobenius form on the dual numbers: it has the dual basis `1, ε` and `ε, 1`. -/
theorem dual_form (x : R[ε]) : x = inl (snd (ε * x)) * 1 + inl (snd (1 * x)) * ε := by
  ext <;> simp

/-- The trace of the multiplication by `y`: the diagonal entries on the basis `1, ε`. -/
def dualTrace (y : R[ε]) : R := fst (y * 1) + snd (y * ε)

/-- The mass of `y` is `snd y`; the trace is `2 fst y`, and this is `snd (y c)` with `c = 2 ε`. -/
theorem dual_trace (y : R[ε]) : dualTrace y = 2 * fst y ∧ dualTrace y = snd (y * (2 * ε)) := by
  have e : dualTrace y = 2 * fst y := by simp [dualTrace, two_mul]
  refine ⟨e, ?_⟩
  rw [e, two_mul ε, mul_add]
  simp [two_mul]

/-- **Cycles of every mass have the same trace.** -/
theorem dual_mass_not_trace (m : R) : snd (inr m : R[ε]) = m ∧ dualTrace (inr m : R[ε]) = 0 := by
  simp [(dual_trace _).1]

/-- **A cycle of mass zero with trace two.** -/
theorem dual_trace_not_mass : snd (1 : R[ε]) = 0 ∧ dualTrace (1 : R[ε]) = 2 := by
  simp [(dual_trace _).1]

end Dual

#print axioms descent_iff_density
#print axioms no_dual_basis_polynomial
#print axioms trace_eq_iff
#print axioms dual_mass_not_trace
#print axioms dual_form
end QOU.MassTheory.DescendedIntegrand
