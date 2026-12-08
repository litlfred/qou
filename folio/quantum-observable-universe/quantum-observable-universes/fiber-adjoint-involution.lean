import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.Core.exists_axiom_2_observability

/-!
# Fibre self-duality, the projective line in the adjoint, and observability

Content block `prop:fiber-adjoint-involution`, in three parts as in the
narrative proof: (1) a non-degenerate Frobenius pairing gives `A ≃ A^*`;
(2) over a commutative ring with `2` a unit, `ρ ↦ 2ρ − 1 = 2σ(ρ)` is a
bijection from the trace-`1` projectors on a two-dimensional fibre onto the
traceless involutions, with inverse `X ↦ ½(X + 1)`, and the shift
`σ(ρ) = ρ − ½` is a bijection from the same projectors onto the traceless `X`
with `(2X)² = 1`;
(3) for `𝔰𝔩₂` the adjoint module has no invariant vector, `Hom(𝟙, Ad) = 0`,
which is `exists_axiom_2_observability` of block `lem:qou-exists-axiom-2`.
`fiber_adjoint_involution` states all three.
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

/-- (1) The map `a ↦ λ(a · −)` is itself bijective: it is the self-duality
`selfDual` as a plain function. -/
theorem pairing_bijective {K A : Type*} [Field K] [Ring A] [Algebra K A] [FiniteDimensional K A]
    (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate) :
    Function.Bijective (pairing lam) := by
  have e : ⇑(pairing lam) = ⇑(selfDual lam h) := by
    funext a; ext b
    rw [selfDual_apply]; rfl
  rw [e]
  exact (selfDual lam h).bijective

/-- (2) **The involution and its inverse.** Over a commutative ring in which
`2` is a unit (`2 * t = 1`), `ρ ↦ 2ρ − 1` is a bijection from the trace-`1`
projectors on a two-dimensional fibre onto the traceless involutions, with
inverse `X ↦ t (X + 1)`. Since `2ρ − 1 = 2σ(ρ)`, this says `σ` is a bijection
from the trace-`1` projectors onto the traceless `X` with `(2X)² = 1`. -/
theorem double_bijOn {R : Type*} [CommRing R] (t : R) (ht : 2 * t = 1) :
    Set.BijOn (fun ρ : Matrix (Fin 2) (Fin 2) R => 2 * ρ - 1)
      {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | X * X = 1 ∧ X.trace = 0} := by
  have hY : ∀ X : Matrix (Fin 2) (Fin 2) R, t • (X + 1) + t • (X + 1) = X + 1 := by
    intro X; rw [← add_smul, ← two_mul, ht, one_smul]
  refine Set.InvOn.bijOn (f' := fun X => t • (X + 1)) ⟨?_, ?_⟩ ?_ ?_
  · -- `t (2ρ − 1 + 1) = ρ`
    intro ρ _
    simp only [sub_add_cancel, two_mul, smul_add, ← add_smul, ← two_mul t, ht, one_smul]
  · -- `2 t (X + 1) − 1 = X`
    intro X _
    simp only [two_mul, hY, add_sub_cancel_right]
  · -- a trace-`1` projector goes to a traceless involution
    rintro ρ ⟨hρ, htr⟩
    refine ⟨two_proj_sub_one_sq ρ hρ, ?_⟩
    rw [Matrix.trace_sub, two_mul, Matrix.trace_add, htr, Matrix.trace_one, Fintype.card_fin]
    norm_num
  · -- a traceless involution goes back to a trace-`1` projector
    rintro X ⟨hX, htr⟩
    refine ⟨?_, ?_⟩
    · have hsq : (X + 1) * (X + 1) = (X + 1) + (X + 1) := by
        rw [add_mul, mul_add, mul_add, hX, mul_one, one_mul, one_mul]; abel
      rw [smul_mul_smul_comm, hsq, smul_add, ← add_smul, ← mul_add, ← two_mul, ht, mul_one]
    · rw [Matrix.trace_smul, Matrix.trace_add, htr, Matrix.trace_one, Fintype.card_fin,
        smul_eq_mul]
      push_cast
      rw [zero_add, mul_comm, ht]

/-- (2) **The inverse.** `X ↦ t (X + 1)` inverts `ρ ↦ 2ρ − 1` on these two
sets (`2 * t = 1`). -/
theorem double_invOn {R : Type*} [CommRing R] (t : R) (ht : 2 * t = 1) :
    Set.InvOn (fun X : Matrix (Fin 2) (Fin 2) R => t • (X + 1))
      (fun ρ : Matrix (Fin 2) (Fin 2) R => 2 * ρ - 1)
      {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | X * X = 1 ∧ X.trace = 0} := by
  have hY : ∀ X : Matrix (Fin 2) (Fin 2) R, t • (X + 1) + t • (X + 1) = X + 1 := by
    intro X; rw [← add_smul, ← two_mul, ht, one_smul]
  refine ⟨?_, ?_⟩
  · intro ρ _
    simp only [sub_add_cancel, two_mul, smul_add, ← add_smul, ← two_mul t, ht, one_smul]
  · intro X _
    simp only [two_mul, hY, add_sub_cancel_right]

/-- (2) **The shift `σ`.** With `σ(ρ) = ρ − t·1` (`t = ½`), `σ` is a bijection
from the trace-`1` projectors onto the traceless `X` with `(2X)² = 1`: it is
`ρ ↦ 2ρ − 1` followed by the invertible scaling `Y ↦ tY`. -/
theorem shift_bijOn {R : Type*} [CommRing R] (t : R) (ht : 2 * t = 1) :
    Set.BijOn (fun ρ : Matrix (Fin 2) (Fin 2) R => ρ - t • 1)
      {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | (2 * X) * (2 * X) = 1 ∧ X.trace = 0} := by
  have h2t : ∀ Y : Matrix (Fin 2) (Fin 2) R, 2 * (t • Y) = Y := by
    intro Y; rw [two_mul, ← add_smul, ← two_mul, ht, one_smul]
  have hscale : Set.BijOn (fun Y : Matrix (Fin 2) (Fin 2) R => t • Y)
      {X | X * X = 1 ∧ X.trace = 0} {X | (2 * X) * (2 * X) = 1 ∧ X.trace = 0} := by
    refine Set.InvOn.bijOn (f' := fun X => 2 * X) ⟨?_, ?_⟩ ?_ ?_
    · intro Y _; exact h2t Y
    · intro X _
      show t • (2 * X) = X
      rw [two_mul, smul_add, ← add_smul, ← two_mul, ht, one_smul]
    · rintro Y ⟨hY, htr⟩
      show 2 * (t • Y) * (2 * (t • Y)) = 1 ∧ (t • Y).trace = 0
      rw [h2t, hY, Matrix.trace_smul, htr, smul_zero]
      exact ⟨rfl, rfl⟩
    · rintro X ⟨hX, htr⟩
      refine ⟨hX, ?_⟩
      show (2 * X).trace = 0
      rw [two_mul, Matrix.trace_add, htr, add_zero]
  have e : ∀ ρ : Matrix (Fin 2) (Fin 2) R, t • (2 * ρ - 1) = ρ - t • 1 := by
    intro ρ
    rw [smul_sub, two_mul, smul_add, ← add_smul, ← two_mul, ht, one_smul]
  exact (hscale.comp (double_bijOn t ht)).congr (fun ρ _ => e ρ)

/-- **Fibre–adjoint involution**, all three items.
(1) For a finite-dimensional algebra `A` over a field `K` whose Frobenius
pairing `λ(ab)` is non-degenerate, `a ↦ λ(a · −)` is a bijection `A → A^*`.
(2) Over a commutative ring `R` with `2 * t = 1`, `ρ ↦ 2ρ − 1 = 2σ(ρ)` is a
bijection from the trace-`1` projectors in `M₂(R)` onto the traceless
involutions, with inverse `X ↦ t (X + 1)`; and the shift
`σ(ρ) = ρ − t·1` is a bijection from the trace-`1` projectors onto the
traceless `X` with `(2X)² = 1`.
(3) Over a domain `D` with `2 ≠ 0`, the adjoint module of `𝔰𝔩₂(D)` has no
nonzero invariant vector, `Hom(𝟙, Ad) = 0`
(`QOU.QuantumObservableUniverse.exists_axiom_2_observability`). -/
theorem fiber_adjoint_involution
    {K A : Type*} [Field K] [Ring A] [Algebra K A] [FiniteDimensional K A]
    (lam : A →ₗ[K] K) (hnd : (pairing lam).Nondegenerate)
    {R : Type*} [CommRing R] (t : R) (ht : 2 * t = 1)
    {D : Type*} [CommRing D] [IsDomain D] (h2 : (2 : D) ≠ 0) :
    Function.Bijective (pairing lam) ∧
      Set.BijOn (fun ρ : Matrix (Fin 2) (Fin 2) R => 2 * ρ - 1)
        {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | X * X = 1 ∧ X.trace = 0} ∧
      Set.InvOn (fun X : Matrix (Fin 2) (Fin 2) R => t • (X + 1))
        (fun ρ : Matrix (Fin 2) (Fin 2) R => 2 * ρ - 1)
        {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | X * X = 1 ∧ X.trace = 0} ∧
      Set.BijOn (fun ρ : Matrix (Fin 2) (Fin 2) R => ρ - t • 1)
        {ρ | ρ * ρ = ρ ∧ ρ.trace = 1} {X | (2 * X) * (2 * X) = 1 ∧ X.trace = 0} ∧
      LieModule.maxTrivSubmodule D (LieAlgebra.SpecialLinear.sl (Fin 2) D)
        (LieAlgebra.SpecialLinear.sl (Fin 2) D) = ⊥ :=
  ⟨pairing_bijective lam hnd, double_bijOn t ht, double_invOn t ht, shift_bijOn t ht,
    QOU.QuantumObservableUniverse.exists_axiom_2_observability h2⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/fiber-adjoint-involution.ts
end QOU.FiberAdjointInvolution
