/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtCube

/-!
# Three-manifolds glued from cubes

A compact three-manifold is given by unit cubes, of which some faces are glued in pairs. The faces
that remain form the boundary, a torus.

Archimedean step: T3 `sideIntegral_glue`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

/-- A face of the unit cube: the coordinate `i` is `1` or `0`. -/
abbrev Side := Fin 3 × Bool

/-- The value of the constant coordinate on a side. -/
def Side.level (f : Side) : ℝ := if f.2 then 1 else 0

/-- The sign of the coordinates `y` of a side against the orientation as a boundary of the cube. -/
def Side.sgn (f : Side) : ℝ := (if f.2 then 1 else -1) * ![1, -1, 1] f.1

/-- The point of the cube with the coordinates `y` on the side. -/
def Side.point (f : Side) (y : Fin 2 → ℝ) : Fin 3 → ℝ := f.1.insertNth f.level y

/-- The determinant of a linear map of the plane. -/
def planeDet (L : Fin 2 → Fin 2 → ℝ) : ℝ := L 0 0 * L 1 1 - L 0 1 * L 1 0

/-- **A compact oriented three-manifold with a torus as boundary, glued from cubes.** The cubes are
indexed by `ι`. A side which is not in the boundary is glued to its mate by an affine map of the
square, which reverses the orientation of the sides. Each side in the boundary has an affine chart
to the universal cover `ℝ²` of the torus, and the squares cover the torus once: the sum of their
signed areas is `1`. -/
structure CubedManifold (ι : Type*) [Fintype ι] where
  /-- The sides in the boundary. -/
  bdry : Finset (ι × Side)
  /-- The side to which a side is glued. -/
  mate : ι × Side → ι × Side
  mate_mate : ∀ f, mate (mate f) = f
  mate_mem : ∀ f, f ∉ bdry → mate f ∉ bdry
  /-- The linear part of the gluing map. -/
  lin : ι × Side → Fin 2 → Fin 2 → ℝ
  /-- The gluing map from the side to its mate. -/
  glue : ι × Side → (Fin 2 → ℝ) → Fin 2 → ℝ
  glue_affine : ∀ f y l, glue f y l = glue f 0 l + ∑ k, lin f l k * y k
  glue_square : ∀ f, f ∉ bdry →
    MeasurePreserving (glue f) (volume.restrict (Icc 0 1)) (volume.restrict (Icc 0 1))
  glue_orient : ∀ f, f ∉ bdry → planeDet (lin f) = -(f.2.sgn * (mate f).2.sgn)
  /-- The linear part of the chart of a side in the boundary. -/
  chart : ι × Side → Fin 2 → Fin 2 → ℝ
  area : ∑ f ∈ bdry, f.2.sgn * planeDet (chart f) = 1

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The restriction of a one-form on the cube to a side. -/
def restr (A : (Fin 3 → ℝ) → Fin 3 → 𝔸) (f : Side) (y : Fin 2 → ℝ) (k : Fin 2) : 𝔸 :=
  A (f.point y) (f.1.succAbove k)

/-- The integral over a side of the two-form `τ (A ∧ B)`, in the coordinates of the side. -/
noncomputable def sideIntegral (τ : 𝔸 →L[ℂ] ℂ) (A B : (Fin 3 → ℝ) → Fin 3 → 𝔸) (f : Side) : ℂ :=
  ∫ y in Icc (0 : Fin 2 → ℝ) 1, τ (restr A f y 0 * restr B f y 1 - restr A f y 1 * restr B f y 0)

/-- Under a gluing map which preserves the area, the integral of `τ (A ∧ B)` over a side is that
over its mate times the determinant. -/
theorem sideIntegral_glue (τ : 𝔸 →L[ℂ] ℂ) {A B A' B' : (Fin 3 → ℝ) → Fin 3 → 𝔸} {f f' : Side}
    {L : Fin 2 → Fin 2 → ℝ} {g : (Fin 2 → ℝ) → Fin 2 → ℝ}
    (hg : MeasurePreserving g (volume.restrict (Icc 0 1)) (volume.restrict (Icc 0 1)))
    (hc : Continuous fun y =>
        τ (restr A' f' y 0 * restr B' f' y 1 - restr A' f' y 1 * restr B' f' y 0))
    (hA : ∀ y ∈ Icc (0 : Fin 2 → ℝ) 1, ∀ k, restr A f y k = ∑ l, (L l k : ℂ) • restr A' f' (g y) l)
    (hB : ∀ y ∈ Icc (0 : Fin 2 → ℝ) 1, ∀ k,
      restr B f y k = ∑ l, (L l k : ℂ) • restr B' f' (g y) l) :
    sideIntegral τ A B f = planeDet L * sideIntegral τ A' B' f' := by
  rw [sideIntegral, sideIntegral, ← hg.map_eq, integral_map hg.aemeasurable
    hc.aestronglyMeasurable, hg.map_eq, ← integral_const_mul]
  refine setIntegral_congr_fun measurableSet_Icc fun y hy => ?_
  beta_reduce
  rw [hA y hy, hA y hy, hB y hy, hB y hy]
  simp only [Fin.sum_univ_two, add_mul, mul_add, smul_mul_smul_comm, map_sub, map_add, map_smul,
    smul_eq_mul, planeDet]
  push_cast
  ring

end MathlibExt.ChernSimonsForm
