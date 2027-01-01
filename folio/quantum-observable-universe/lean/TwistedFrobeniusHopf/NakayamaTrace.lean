import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-!
# The two loop closures of a Frobenius pairing differ by the square of the Nakayama automorphism

Let `h` be a linear functional on an algebra `A` with `h (a * b) = h (b * ν a)`, and let `Σ xᵢ ⊗ yᵢ` be
the copairing of `(a, b) ↦ h (a * b)`. The loop closures of an endomorphism `f` are
`tr_L f = Σ h (f xᵢ * yᵢ)` and `tr_R f = Σ h (xᵢ * f yᵢ)`. Then `tr_L f = tr_R (ν ∘ ν ∘ f)`
(`leftLoop_eq_rightLoop_sq`): each of the two passes one factor across the pairing, in opposite
directions. The untwisted equality `tr_L = tr_R` holds if `ν ∘ ν = id`.
-/

set_option autoImplicit false

namespace TwistedFrobeniusHopf.NakayamaTrace

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] (h : A →ₗ[R] R) (s : Finset ι) (x y : ι → A)

/-- The trace of `g` read in the basis `x` equals its trace read in the basis `y`. -/
theorem sum_dual_bases (hx : ∀ b, ∑ i ∈ s, h (y i * b) • x i = b)
    (hy : ∀ a, ∑ i ∈ s, h (a * x i) • y i = a) (g : A →ₗ[R] A) :
    ∑ i ∈ s, h (y i * g (x i)) = ∑ j ∈ s, h (g (y j) * x j) := by
  have e1 : ∀ i, h (y i * g (x i)) = ∑ j ∈ s, h (x i * x j) * h (y i * g (y j)) := fun i => by
    conv_lhs => rw [← hy (x i)]
    simp only [map_sum, map_smul, Finset.mul_sum, mul_smul_comm, smul_eq_mul]
  have e2 : ∀ j, h (g (y j) * x j) = ∑ i ∈ s, h (x i * x j) * h (y i * g (y j)) := fun j => by
    conv_lhs => rw [← hx (g (y j))]
    simp only [Finset.sum_mul, map_sum, smul_mul_assoc, map_smul, smul_eq_mul]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  simp only [e1, e2]
  exact Finset.sum_comm

/-- **The two loop closures differ by `ν²`.** -/
theorem leftLoop_eq_rightLoop_sq (ν : A →ₗ[R] A) (hν : ∀ a b, h (a * b) = h (b * ν a))
    (hx : ∀ b, ∑ i ∈ s, h (y i * b) • x i = b) (hy : ∀ a, ∑ i ∈ s, h (a * x i) • y i = a)
    (f : A →ₗ[R] A) :
    ∑ i ∈ s, h (f (x i) * y i) = ∑ i ∈ s, h (x i * ν (ν (f (y i)))) := by
  calc ∑ i ∈ s, h (f (x i) * y i) = ∑ i ∈ s, h (y i * (ν ∘ₗ f) (x i)) :=
        Finset.sum_congr rfl fun i _ => hν _ _
    _ = ∑ i ∈ s, h ((ν ∘ₗ f) (y i) * x i) := sum_dual_bases h s x y hx hy _
    _ = _ := Finset.sum_congr rfl fun i _ => hν _ _

end TwistedFrobeniusHopf.NakayamaTrace
