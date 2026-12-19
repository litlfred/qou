/-
Copyright (c) 2026 Leitner. All rights reserved.
Released under CC BY 4.0.
-/
import QOU.BraidsAndKnots.CasimirConnectionFlatness
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic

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

/-! ### The three-strand connection form squares to zero

At a point `z = (z₁, z₂, z₃)` with `z_i − z_j` invertible, the one-forms
`ω_{ij} = (z_i − z_j)⁻¹ (dz_i − dz_j)` live in the exterior algebra of `R³`. In
`Λ(R³) ⊗ U(𝔤𝔩₃)` the connection form `Ω = ω₁₂ K₁₂ + ω₂₃ K₂₃ + ω₁₃ K₁₃` satisfies
`Ω ∧ Ω = 0` (`casimirOmega_sq_eq_zero`). With `dω_{ij} = 0` (not formalised here) this
is the flatness of the Casimir connection `d − h Ω` on three strands. -/

section ThreeStrands

open TensorProduct

/-- The exterior algebra of `R³`, the fibre of the forms at a point. -/
abbrev Forms3 := ExteriorAlgebra R (Fin 3 → R)

/-- `dz_i`. -/
def dz (i : Fin 3) : Fin 3 → R := Pi.single i 1

variable {R}

/-- The Arnold relation at a point, for the forms `ω_{ij} = u_{ij} (dz_i − dz_j)`
with `u_{ij} (z_i − z_j) = 1`. -/
theorem arnold {z₁ z₂ z₃ u₁₂ u₂₃ u₁₃ : R} (h₁₂ : u₁₂ * (z₁ - z₂) = 1)
    (h₂₃ : u₂₃ * (z₂ - z₃) = 1) (h₁₃ : u₁₃ * (z₁ - z₃) = 1) :
    let p : Forms3 R := u₁₂ • ExteriorAlgebra.ι R (dz R 0 - dz R 1)
    let q : Forms3 R := u₂₃ • ExteriorAlgebra.ι R (dz R 1 - dz R 2)
    let r : Forms3 R := u₁₃ • ExteriorAlgebra.ι R (dz R 0 - dz R 2)
    p * q + q * r + r * p = 0 := by
  intro p q r
  have hu : u₁₂ * u₂₃ - u₂₃ * u₁₃ - u₁₃ * u₁₂ = 0 := by
    linear_combination -(u₁₂ * u₂₃) * h₁₃ + u₁₃ * u₂₃ * h₁₂ + u₁₃ * u₁₂ * h₂₃
  have key : ∀ x y : Forms3 R, y * x = -(x * y) → x * x = 0 → y * y = 0 →
      (u₁₂ • x) * (u₂₃ • y) + (u₂₃ • y) * (u₁₃ • (x + y)) + (u₁₃ • (x + y)) * (u₁₂ • x) =
        (u₁₂ * u₂₃ - u₂₃ * u₁₃ - u₁₃ * u₁₂) • (x * y) := by
    intro x y hyx hxx hyy
    simp only [smul_mul_smul_comm, mul_add, add_mul, hyx, hxx, hyy, add_zero, zero_add, sub_smul,
      smul_neg]
    abel
  have hxy : ExteriorAlgebra.ι R (dz R 0 - dz R 2) =
      ExteriorAlgebra.ι R (dz R 0 - dz R 1) + ExteriorAlgebra.ι R (dz R 1 - dz R 2) := by
    rw [← map_add]; congr 1; abel
  have e := key (ExteriorAlgebra.ι R (dz R 0 - dz R 1)) (ExteriorAlgebra.ι R (dz R 1 - dz R 2))
    (eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap _ _))
    (ExteriorAlgebra.ι_sq_zero _) (ExteriorAlgebra.ι_sq_zero _)
  simp only [p, q, r, hxy, e, hu, zero_smul]

variable (R)

/-- The coefficient `K_{ij}` in `Λ(R³) ⊗ U(𝔤𝔩₃)`. -/
noncomputable def bigK (i j : Fin 3) :
    Forms3 R ⊗[R] UniversalEnvelopingAlgebra R (Module.End R (Fin 3 → R)) :=
  Algebra.TensorProduct.includeRight (casimirK (uglUnit R (Fin 3)) i j)

/-- A form in `Λ(R³) ⊗ U(𝔤𝔩₃)`. -/
noncomputable def bigω (w : Forms3 R) :
    Forms3 R ⊗[R] UniversalEnvelopingAlgebra R (Module.End R (Fin 3 → R)) :=
  Algebra.TensorProduct.includeLeft (S := R) w

variable {R}

theorem bigω_zero : bigω R 0 = 0 := map_zero _
theorem bigω_neg (w : Forms3 R) : bigω R (-w) = -bigω R w := map_neg _ _
theorem bigω_add (a b : Forms3 R) : bigω R (a + b) = bigω R a + bigω R b := map_add _ _ _
theorem bigω_mul (a b : Forms3 R) : bigω R a * bigω R b = bigω R (a * b) := (map_mul _ _ _).symm

theorem commute_bigK_bigω (i j : Fin 3) (w : Forms3 R) : Commute (bigK R i j) (bigω R w) := by
  simp only [bigK, bigω, Algebra.TensorProduct.includeRight_apply,
    Algebra.TensorProduct.includeLeft_apply]
  exact (Commute.one_left _).tmul (Commute.one_right _)

theorem bigK_A2 {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    Commute (bigK R i j) (bigK R i j + bigK R j k + bigK R i k) := by
  simp only [bigK, ← map_add]
  exact (casimirK_commute_A2 (ugl_relations R (Fin 3)) hij hik hjk).map _

/-- **The three-strand Casimir connection form squares to zero.** At a point with
`z_i − z_j` invertible, `Ω ∧ Ω = 0` in `Λ(R³) ⊗ U(𝔤𝔩₃)`. -/
theorem casimirOmega_sq_eq_zero {z₁ z₂ z₃ u₁₂ u₂₃ u₁₃ : R} (h₁₂ : u₁₂ * (z₁ - z₂) = 1)
    (h₂₃ : u₂₃ * (z₂ - z₃) = 1) (h₁₃ : u₁₃ * (z₁ - z₃) = 1) :
    let Ω := bigω R (u₁₂ • ExteriorAlgebra.ι R (dz R 0 - dz R 1)) * bigK R 0 1 +
      bigω R (u₂₃ • ExteriorAlgebra.ι R (dz R 1 - dz R 2)) * bigK R 1 2 +
      bigω R (u₁₃ • ExteriorAlgebra.ι R (dz R 0 - dz R 2)) * bigK R 0 2
    Ω * Ω = 0 := by
  intro Ω
  have ha := arnold h₁₂ h₂₃ h₁₃
  simp only at ha
  set p := u₁₂ • ExteriorAlgebra.ι R (dz R 0 - dz R 1)
  set q := u₂₃ • ExteriorAlgebra.ι R (dz R 1 - dz R 2)
  set r := u₁₃ • ExteriorAlgebra.ι R (dz R 0 - dz R 2)
  have sq : ∀ (c : R) (v : Fin 3 → R), (c • ExteriorAlgebra.ι R v) * (c • ExteriorAlgebra.ι R v) = 0 :=
    fun c v => by rw [smul_mul_smul_comm, ExteriorAlgebra.ι_sq_zero, smul_zero]
  have anti : ∀ (c d : R) (v w : Fin 3 → R),
      (d • ExteriorAlgebra.ι R w) * (c • ExteriorAlgebra.ι R v) =
        -((c • ExteriorAlgebra.ι R v) * (d • ExteriorAlgebra.ι R w)) := fun c d v w => by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm d c, ← smul_neg]
    congr 1
    exact eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap _ _)
  have L := bigω_mul (R := R)
  refine omega_sq_eq_zero (p := bigω R p) (q := bigω R q) (r := bigω R r)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_
    (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _)
    (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _)
    (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _) (commute_bigK_bigω _ _ _)
    (bigK_A2 (by decide) (by decide) (by decide)) ?_
  · rw [L, sq, bigω_zero]
  · rw [L, sq, bigω_zero]
  · rw [L, sq, bigω_zero]
  · rw [L, L, anti, bigω_neg]
  · rw [L, L, anti, bigω_neg]
  · rw [L, L, anti, bigω_neg]
  · rw [L, L, L, ← bigω_add, ← bigω_add, ha, bigω_zero]
  · have h := bigK_A2 (R := R) (i := 1) (j := 2) (k := 0) (by decide) (by decide) (by decide)
    have e : bigK R 1 2 + bigK R 2 0 + bigK R 1 0 = bigK R 0 1 + bigK R 1 2 + bigK R 0 2 := by
      have s1 : bigK R 2 0 = bigK R 0 2 := by rw [bigK, casimirK_symm]; rfl
      have s2 : bigK R 1 0 = bigK R 0 1 := by rw [bigK, casimirK_symm]; rfl
      rw [s1, s2]; abel
    rwa [e] at h

end ThreeStrands

end QOU.BraidsAndKnots.CasimirFlatness
