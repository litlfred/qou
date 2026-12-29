import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.Ring

/-!
# The volume constraint (axiom W2) of a quantum observable universe: the determinant volume form on `R²`

Content block `lem:qou-exists-axiom-4`. On `V = R²` over any commutative ring
`R`, the volume form `ε(v, w) = v₀w₁ − v₁w₀` is the determinant of the pair
`(v, w)`. It is alternating, it is non-zero on the standard basis, and a linear
map `g` scales it by `det g`. So every `g ∈ SL₂(R)` preserves it, which is the
volume constraint `ε ∘ Λ²(g) = ε` for the volume form of axiom W2. Ring-first: no field, no `ℂ`.
The `q`-deformed determinant of `SL_q(2)` is the cited case [kassel1995, IV.6].
-/

namespace QOU.QuantumObservableUniverse

open Matrix

variable {R : Type*} [CommRing R]

/-- The determinant volume form `ε(v, w) = v₀ w₁ − v₁ w₀` on `R²`. -/
def volumeForm (v w : Fin 2 → R) : R := v 0 * w 1 - v 1 * w 0

/-- `ε` is alternating, so it is defined on `Λ²V`. -/
theorem volumeForm_self (v : Fin 2 → R) : volumeForm v v = 0 := by
  unfold volumeForm; ring

/-- `ε` is non-degenerate: it takes the value `1` on the standard basis. -/
theorem volumeForm_basis :
    volumeForm (Pi.single 0 (1 : R)) (Pi.single 1 1) = 1 := by
  simp [volumeForm]

/-- A linear map scales `ε` by its determinant. -/
theorem volumeForm_mulVec (g : Matrix (Fin 2) (Fin 2) R) (v w : Fin 2 → R) :
    volumeForm (g *ᵥ v) (g *ᵥ w) = g.det * volumeForm v w := by
  simp only [volumeForm, mulVec, dotProduct, Fin.sum_univ_two, det_fin_two]
  ring

/-- **The volume constraint (axiom W2) for the standard representation.** Every `g ∈ SL₂(R)` preserves
the determinant volume form: `ε ∘ Λ²(g) = ε`. -/
theorem exists_axiom_4_volume (g : SpecialLinearGroup (Fin 2) R) (v w : Fin 2 → R) :
    volumeForm ((g : Matrix (Fin 2) (Fin 2) R) *ᵥ v) ((g : Matrix (Fin 2) (Fin 2) R) *ᵥ w)
      = volumeForm v w := by
  rw [volumeForm_mulVec, g.2, one_mul]

/-- **Bundled statement of `lem:qou-exists-axiom-4`.** On `R²` over any commutative ring, the
determinant volume form `ε` is alternating (`ε(v, v) = 0`), normalised (`ε(e₀, e₁) = 1`) and
`SL₂(R)`-invariant (`ε(gv, gw) = ε(v, w)`). -/
theorem exists_axiom_4_volume_statement :
    (∀ v : Fin 2 → R, volumeForm v v = 0) ∧
    volumeForm (Pi.single 0 (1 : R)) (Pi.single 1 1) = 1 ∧
    (∀ (g : SpecialLinearGroup (Fin 2) R) (v w : Fin 2 → R),
      volumeForm ((g : Matrix (Fin 2) (Fin 2) R) *ᵥ v) ((g : Matrix (Fin 2) (Fin 2) R) *ᵥ w)
        = volumeForm v w) :=
  ⟨volumeForm_self, volumeForm_basis, exists_axiom_4_volume⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-exists-axiom-4.ts
-- Ref: [kassel1995] Quantum Groups, IV.6 (the q-determinant)
end QOU.QuantumObservableUniverse
