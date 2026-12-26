import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Ring.Equiv
import Mathlib.RingTheory.Ideal.Nonunits

/-!
# Newton steps commute with ring automorphisms

Over any commutative ring `K`, with `σ : K ≃+* K` a ring automorphism (complex conjugation is the
intended instance). The Newton step is `z ↦ z − f z · (g z)⁻¹`. Here `⁻¹` is `Ring.inverse`, which
is `0` on non-units, so no field is used.

* `newtonStep_equivariant`: if `f` and `g` commute with `σ`, so does the Newton step.
* `equivariant_fixed`, `iterate_fixed`: an equivariant map sends `σ`-fixed points to `σ`-fixed
  points, so every Newton iterate of a fixed seed is fixed.
* `equivariant_aeval`: a polynomial over a subring that `σ` fixes, evaluated in `K`, commutes
  with `σ`.

The archimedean step of the original application (a limit of fixed points is fixed, so a real
Newton seed cannot reach the cusp `e^{iπ/3}`) stays in
`QOU.Transcendental.Nuclear.NewtonRealityInvariance`.
-/

namespace MathlibExt.NewtonEquivariance

variable {K : Type*} [CommRing K] (σ : K ≃+* K)

/-- `f : K → K` commutes with `σ`. -/
def Equivariant (f : K → K) : Prop := ∀ z, σ (f z) = f (σ z)

/-- The Newton step `z ↦ z − f z · (g z)⁻¹`, where `Ring.inverse` is `0` on non-units. -/
noncomputable def newtonStep (f g : K → K) (z : K) : K := z - f z * Ring.inverse (g z)

theorem map_ringInverse (x : K) : σ (Ring.inverse x) = Ring.inverse (σ x) := by
  by_cases hx : IsUnit x
  · have hσ : IsUnit (σ x) := hx.map σ
    calc σ (Ring.inverse x) = σ (Ring.inverse x) * (σ x * Ring.inverse (σ x)) := by
          rw [Ring.mul_inverse_cancel _ hσ, mul_one]
      _ = σ (Ring.inverse x * x) * Ring.inverse (σ x) := by rw [map_mul]; ring
      _ = Ring.inverse (σ x) := by rw [Ring.inverse_mul_cancel _ hx, map_one, one_mul]
  · have hσ : ¬ IsUnit (σ x) := fun h => hx (by simpa using h.map σ.symm)
    rw [Ring.inverse_non_unit _ hx, Ring.inverse_non_unit _ hσ, map_zero]

variable {σ}

theorem newtonStep_equivariant {f g : K → K} (hf : Equivariant σ f) (hg : Equivariant σ g) :
    Equivariant σ (newtonStep f g) := by
  intro z
  simp only [newtonStep, map_sub, map_mul, map_ringInverse, hf z, hg z]

theorem equivariant_fixed {f : K → K} (hf : Equivariant σ f) {z : K} (hz : σ z = z) :
    σ (f z) = f z := by
  rw [hf z, hz]

theorem iterate_fixed {f g : K → K} (hf : Equivariant σ f) (hg : Equivariant σ g)
    {z₀ : K} (hz : σ z₀ = z₀) (n : ℕ) :
    σ ((newtonStep f g)^[n] z₀) = (newtonStep f g)^[n] z₀ := by
  induction n with
  | zero => simpa using hz
  | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact equivariant_fixed (newtonStep_equivariant hf hg) ih

/-- A polynomial over `R`, evaluated in `K`, commutes with any automorphism fixing `R`. -/
theorem equivariant_aeval {R : Type*} [CommRing R] [Algebra R K]
    (hσ : ∀ r : R, σ (algebraMap R K r) = algebraMap R K r) (p : Polynomial R) :
    Equivariant σ fun z => p.aeval z := by
  intro z
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | monomial n a =>
      simp only [Polynomial.aeval_monomial, map_mul, map_pow, hσ]

end MathlibExt.NewtonEquivariance
