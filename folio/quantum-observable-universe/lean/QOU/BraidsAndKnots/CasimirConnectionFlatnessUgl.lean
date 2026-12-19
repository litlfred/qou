/-
Copyright (c) 2026 Leitner. All rights reserved.
Released under CC BY 4.0.
-/
import QOU.BraidsAndKnots.CasimirConnectionFlatness
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.LinearAlgebra.Pi

/-!
# The type-A holonomy relations hold in `U(𝔤𝔩_n)`

Non-vacuity for `CasimirConnectionFlatness`: the images in the universal
enveloping algebra of `𝔤𝔩_n = End_R(Rⁿ)` of the elementary endomorphisms
`e_{ij} = (single i) ∘ (proj j)` satisfy `GLRelations`, so the `A₁ × A₁` and `A₂`
holonomy relations of the Casimir connection hold there.

`e_{ij}` is written basis-free as a linear map rather than as a matrix unit.
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

variable (R : Type*) [CommRing R] (n : Type*) [Fintype n] [DecidableEq n]

/-- The elementary endomorphism `e_{ij} = (single i) ∘ (proj j)` of `n → R`. -/
def glUnit (i j : n) : Module.End R (n → R) :=
  LinearMap.single R (fun _ => R) i ∘ₗ LinearMap.proj j

theorem glUnit_mul (i j k l : n) :
    glUnit R n i j * glUnit R n k l = if j = k then glUnit R n i l else 0 := by
  ext v m
  by_cases hjk : j = k
  · subst hjk
    simp [glUnit, Pi.single_apply]
  · simp [glUnit, Pi.single_apply, hjk]

/-- The images of the elementary endomorphisms in `U(𝔤𝔩_n)`. -/
noncomputable def uglUnit (i j : n) :
    UniversalEnvelopingAlgebra R (Module.End R (n → R)) :=
  UniversalEnvelopingAlgebra.ι R (glUnit R n i j)

/-- The elementary endomorphisms satisfy the `𝔤𝔩` relations in `U(𝔤𝔩_n)`. -/
theorem ugl_relations : GLRelations (uglUnit R n) := by
  intro i j k l
  have hb : uglUnit R n i j * uglUnit R n k l - uglUnit R n k l * uglUnit R n i j =
      UniversalEnvelopingAlgebra.ι R ⁅glUnit R n i j, glUnit R n k l⁆ := by
    rw [LieHom.map_lie, Ring.lie_def]; rfl
  rw [hb, Ring.lie_def, glUnit_mul, glUnit_mul]
  split_ifs <;> simp [uglUnit]

/-- The `A₂` holonomy relation in `U(𝔤𝔩_n)`. -/
theorem ugl_casimirK_commute_A2 {i j k : n} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    Commute (casimirK (uglUnit R n) i j)
      (casimirK (uglUnit R n) i j + casimirK (uglUnit R n) j k +
        casimirK (uglUnit R n) i k) :=
  casimirK_commute_A2 (ugl_relations R n) hij hik hjk

end QOU.BraidsAndKnots.CasimirFlatness
