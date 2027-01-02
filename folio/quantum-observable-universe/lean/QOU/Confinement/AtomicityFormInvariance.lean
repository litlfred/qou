import QOU.Confinement.AtomicitySelfDualToSymplectic

/-!
# Atomicity T6: an infinitesimal automorphism that kills the volume form is symplectic

Bean `qou-atsd-t6`. The class `SelfDualToSymplectic l R 𝔤` asks for `𝔤 ≤ 𝔰𝔭(l)`. This file
proves that this is the same as asking that every `A ∈ 𝔤` annihilates the duality pairing
`ε(x, y) = xᵀ J y` as a derivation:

  `ε(A x, y) + ε(x, A y) = 0`   for all `x, y`.

So the Tannakian premise reduces to one statement: the Lie algebra of the Tannaka group
annihilates the morphism `ε : V ⊗ V → 𝟙`. That is how the Tannaka group is defined (tensor
automorphisms of the fibre functor commute with every morphism), but the passage from the
group to its Lie algebra is not formalised here. The class remains uninhabited in general;
`selfDualToSymplectic_of_annihilates` builds an instance only from the annihilation
hypothesis.

Tier: proved (the equivalence); conditional (the instance, on annihilation).
-/

namespace QOU.Atomicity.FormInvariance

open LieAlgebra Matrix

variable {l R : Type*} [DecidableEq l] [Fintype l] [CommRing R]

-- v4.35 port: `LieRing.ofAssociativeRing` is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing

/-- The duality pairing `ε(x, y) = x ⬝ᵥ (J *ᵥ y)`. -/
def pairing (x y : l ⊕ l → R) : R := x ⬝ᵥ (Matrix.J l R *ᵥ y)

/-- `A` annihilates the pairing as a derivation. -/
def Annihilates (A : Matrix (l ⊕ l) (l ⊕ l) R) : Prop :=
  ∀ x y : l ⊕ l → R, pairing (A *ᵥ x) y + pairing x (A *ᵥ y) = 0

theorem pairing_derivation (A : Matrix (l ⊕ l) (l ⊕ l) R) (x y : l ⊕ l → R) :
    pairing (A *ᵥ x) y + pairing x (A *ᵥ y) = x ⬝ᵥ ((Aᵀ * J l R + J l R * A) *ᵥ y) := by
  unfold pairing
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_mulVec, Matrix.mulVec_mulVec,
    ← Matrix.dotProduct_mulVec, Matrix.add_mulVec, dotProduct_add,
    Matrix.dotProduct_mulVec x (Aᵀ * J l R)]

/-- **Annihilating the pairing is exactly membership in `𝔰𝔭(l)`.** -/
theorem annihilates_iff_mem_sp (A : Matrix (l ⊕ l) (l ⊕ l) R) :
    Annihilates A ↔ A ∈ Symplectic.sp l R := by
  show _ ↔ A ∈ skewAdjointMatricesLieSubalgebra (Matrix.J l R)
  rw [mem_skewAdjointMatricesLieSubalgebra, mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair Annihilates
  simp only [pairing_derivation]
  have key : Aᵀ * J l R = J l R * -A ↔ Aᵀ * J l R + J l R * A = 0 := by
    rw [Matrix.mul_neg, ← sub_eq_zero, sub_neg_eq_add]
  rw [key]
  constructor
  · intro h
    ext i j
    have := h (Pi.single i 1) (Pi.single j 1)
    simpa [Matrix.mulVec_single, single_dotProduct] using this
  · intro h x y
    rw [h, Matrix.zero_mulVec, dotProduct_zero]

/-- **T6 reduced to annihilation.** If every element of `𝔤` annihilates the duality pairing,
`𝔤` satisfies the Tannakian premise `SelfDualToSymplectic`. -/
theorem selfDualToSymplectic_of_annihilates
    (𝔤 : LieSubalgebra R (Matrix (l ⊕ l) (l ⊕ l) R)) (h : ∀ A ∈ 𝔤, Annihilates A) :
    QOU.Atomicity.SelfDualToSymplectic l R 𝔤 :=
  ⟨fun A hA => (annihilates_iff_mem_sp A).mp (h A hA)⟩

end QOU.Atomicity.FormInvariance
