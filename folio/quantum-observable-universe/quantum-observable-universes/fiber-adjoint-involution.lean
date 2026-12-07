import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Fibre self-duality, the projective line in the adjoint, and observability

Content block `prop:fiber-adjoint-involution`, in three parts as in the
narrative proof: (1) a non-degenerate Frobenius pairing gives `A ≃ A^*`;
(2) for a rank-one projector `ρ` on a two-dimensional fibre, the traceless part
`σ(ρ) = ρ − ½` is determined by `ρ` and back, and `2σ(ρ)` is an involution;
(3) for `𝔰𝔩₂` the adjoint module has no invariant vector, `Hom(𝟙, Ad) = 0`,
which is `exists_axiom_2_observability` of block `lem:qou-exists-axiom-2`.
-/

namespace QOU.FiberAdjointInvolution


/-- (1) **Self-duality.** A non-degenerate Frobenius pairing `λ(ab)` on a
finite-dimensional algebra gives `A ≃ A^*`, `a ↦ λ(a · −)`. -/
def pairing {K A : Type*} [Field K] [Ring A] [Algebra K A] (lam : A →ₗ[K] K) :
    LinearMap.BilinForm K A :=
  (LinearMap.mul K A).compr₂ lam

noncomputable def selfDual {K A : Type*} [Field K] [Ring A] [Algebra K A] [FiniteDimensional K A]
    (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate) :
    A ≃ₗ[K] Module.Dual K A :=
  (pairing lam).toDual h

theorem selfDual_apply {K A : Type*} [Field K] [Ring A] [Algebra K A] [FiniteDimensional K A]
    (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate) (a b : A) :
    selfDual lam h a b = lam (a * b) :=
  LinearMap.BilinForm.toDual_def h

/-- (2a) **The involution.** In any ring, a projector `ρ² = ρ` gives an
involution `(2ρ − 1)² = 1`. -/
theorem two_proj_sub_one_sq {E : Type*} [Ring E] (ρ : E) (h : ρ * ρ = ρ) :
    (2 * ρ - 1) * (2 * ρ - 1) = 1 := by
  have e : (2 * ρ - 1) * (2 * ρ - 1) = 4 * (ρ * ρ) - 4 * ρ + 1 := by noncomm_ring
  rw [e, h]; noncomm_ring

/-- (2b) **Traceless part and its inverse.** On a two-dimensional fibre over a
ring with `2` invertible, a projector of trace `1` has traceless part
`σ(ρ) = ρ − ½`, and `ρ = σ(ρ) + ½` recovers it, so the embedding of
`ℙ(V)` into the traceless matrices is injective. -/
theorem traceless_part {R : Type*} [CommRing R] [Invertible (2 : R)]
    (ρ : Matrix (Fin 2) (Fin 2) R) (htr : ρ.trace = 1) :
    (ρ - ⅟(2 : R) • 1).trace = 0 ∧ (ρ - ⅟(2 : R) • 1) + ⅟(2 : R) • 1 = ρ := by
  refine ⟨?_, sub_add_cancel _ _⟩
  rw [Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one, htr, Fintype.card_fin]
  simp only [smul_eq_mul, Nat.cast_ofNat, invOf_mul_self, sub_self]

/-- **Fibre–adjoint involution**, part (2): a rank-one projector on a
two-dimensional fibre gives an involution `2ρ − 1`, and its traceless part
`ρ − ½` is traceless and recovers `ρ`. Part (1) is `selfDual`; part (3),
`Hom(𝟙, Ad) = 0` for `𝔰𝔩₂`, is `QOU.QuantumObservableUniverse.exists_axiom_2_observability`
(block `lem:qou-exists-axiom-2`). -/
theorem fiber_adjoint_involution {K : Type*} [Field K] [Invertible (2 : K)]
    (ρ : Matrix (Fin 2) (Fin 2) K) (hρ : ρ * ρ = ρ) (htr : ρ.trace = 1) :
    (2 * ρ - 1) * (2 * ρ - 1) = 1 ∧ (ρ - ⅟(2 : K) • 1).trace = 0 ∧
      (ρ - ⅟(2 : K) • 1) + ⅟(2 : K) • 1 = ρ :=
  ⟨two_proj_sub_one_sq ρ hρ, traceless_part ρ htr⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/fiber-adjoint-involution.ts
end QOU.FiberAdjointInvolution
