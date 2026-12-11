import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import QOU.Core.RileyParabolicRepresentation

/-!
# QOU.Core.RileyKnotGroups — Riley's holonomies of `4₁` and `5₂`, over a commutative ring

The two-bridge knot groups `π₁(S³ ∖ 4₁)` and `π₁(S³ ∖ 5₂)` as presented groups, and
Riley's parabolic representations into `SL(2, R)` for any commutative ring `R`:
`x ↦ [[1, 1], [0, 1]]`, `y ↦ [[1, 0], [−u, 1]]`, a homomorphism as soon as `u` is a root
of the Riley polynomial (`ω² + ω + 1` for `4₁`, `u³ − u² + 2u − 1` for `5₂`). The matrix
relations are `QOU.Core.RileyParabolicRepresentation.figureEight_relation` and
`fiveTwo_relation`; this file lifts them to `SL(2, R)` and to the presented groups.

The complex root `ω = e^{2πi/3}` (which needs `√3`) and everything measured in `H³` are
in `QOU.Transcendental.MassTheory.KnotComplementVolume`.

No `sorry`, no axiom, no empirical input.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-/

namespace QOU.Core.RileyKnotGroups

open QOU.Core.RileyParabolicRepresentation

variable {R : Type*} [CommRing R]

/-- Riley's meridian `X` as an element of `SL(2, R)`. -/
def rX : Matrix.SpecialLinearGroup (Fin 2) R := ⟨rileyX, det_rileyX⟩

/-- Riley's meridian `Y(u)` as an element of `SL(2, R)`. -/
def rY (u : R) : Matrix.SpecialLinearGroup (Fin 2) R := ⟨rileyY u, det_rileyY u⟩

theorem coe_rX_inv :
    (((rX : Matrix.SpecialLinearGroup (Fin 2) R)⁻¹ : Matrix.SpecialLinearGroup (Fin 2) R) :
      Matrix (Fin 2) (Fin 2) R) = rileyXinv := by
  rw [Matrix.SpecialLinearGroup.coe_inv]
  ext i j; fin_cases i <;> fin_cases j <;> simp [rX, rileyX, rileyXinv, Matrix.adjugate_fin_two]

theorem coe_rY_inv (u : R) :
    ((((rY u)⁻¹ : Matrix.SpecialLinearGroup (Fin 2) R)) : Matrix (Fin 2) (Fin 2) R) =
      rileyYinv u := by
  rw [Matrix.SpecialLinearGroup.coe_inv]
  ext i j; fin_cases i <;> fin_cases j <;> simp [rY, rileyY, rileyYinv, Matrix.adjugate_fin_two]

/-- Riley's `4₁` relation `W X = Y W` in `SL(2, R)`, `W = X⁻¹ Y X Y⁻¹`, at a root of
`ω² + ω + 1`. -/
theorem figureEight_relation_SL {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    (rX⁻¹ * rY ω * rX * (rY ω)⁻¹) * rX = rY ω * (rX⁻¹ * rY ω * rX * (rY ω)⁻¹) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, coe_rX_inv, coe_rY_inv]
  exact figureEight_relation hω

/-- Riley's `5₂` relation in `SL(2, R)`, `W = X Y X⁻¹ Y⁻¹ X Y`, at a root of
`u³ − u² + 2u − 1`. -/
theorem fiveTwo_relation_SL {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) * rX =
      rY u * (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, coe_rX_inv, coe_rY_inv]
  exact fiveTwo_relation hu

/-- A free group on a countable type is countable (it is a quotient of a list type). -/
theorem countable_freeGroup : Countable (FreeGroup (Fin 2)) := by
  unfold FreeGroup; infer_instance

theorem countable_presentedGroup (rels : Set (FreeGroup (Fin 2))) :
    Countable (PresentedGroup rels) := by
  haveI := countable_freeGroup
  exact (QuotientGroup.mk'_surjective _).countable

/-- The relator `W x W⁻¹ y⁻¹` of the two-bridge presentation, `W = x⁻¹ y x y⁻¹`. -/
def figureEightRelator : FreeGroup (Fin 2) :=
  let x := FreeGroup.of (0 : Fin 2)
  let y := FreeGroup.of (1 : Fin 2)
  let W := x⁻¹ * y * x * y⁻¹
  W * x * W⁻¹ * y⁻¹

/-- **The figure-eight knot group** `⟨x, y | W x = y W⟩`. -/
abbrev figureEightKnotGroup := PresentedGroup ({figureEightRelator} : Set (FreeGroup (Fin 2)))

/-- The meridian images. -/
def rileyGens (u : R) : Fin 2 → Matrix.SpecialLinearGroup (Fin 2) R := ![rX, rY u]

/-- A relation `W X = Y W` in a group makes the relator vanish. -/
theorem relator_eq_one {G : Type*} [Group G] {W X Y : G} (h : W * X = Y * W) :
    W * X * W⁻¹ * Y⁻¹ = 1 := by
  rw [h, mul_assoc Y, mul_inv_cancel, mul_one, mul_inv_cancel]

/-- **Riley's holonomy of `4₁`** into `SL(2, R)` at a root `ω` of `ω² + ω + 1`. -/
def rileyHolonomy₄₁Of {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figureEightKnotGroup →* Matrix.SpecialLinearGroup (Fin 2) R :=
  PresentedGroup.toGroup (f := rileyGens ω) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [figureEightRelator, map_mul, map_inv, FreeGroup.lift_apply_of, rileyGens]
    exact relator_eq_one (figureEight_relation_SL hω))

/-- The `5₂` relator `W x W⁻¹ y⁻¹`, `W = x y x⁻¹ y⁻¹ x y`. -/
def fiveTwoRelator : FreeGroup (Fin 2) :=
  let x := FreeGroup.of (0 : Fin 2)
  let y := FreeGroup.of (1 : Fin 2)
  let W := x * y * x⁻¹ * y⁻¹ * x * y
  W * x * W⁻¹ * y⁻¹

/-- **The `5₂` knot group.** -/
abbrev fiveTwoKnotGroup := PresentedGroup ({fiveTwoRelator} : Set (FreeGroup (Fin 2)))

/-- **Riley's holonomy of `5₂`** into `SL(2, R)` at a root `u` of `u³ − u² + 2u − 1`. -/
def rileyHolonomy₅₂ {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    fiveTwoKnotGroup →* Matrix.SpecialLinearGroup (Fin 2) R :=
  PresentedGroup.toGroup (f := rileyGens u) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [fiveTwoRelator, map_mul, map_inv, FreeGroup.lift_apply_of, rileyGens]
    exact relator_eq_one (fiveTwo_relation_SL hu))

/-- **Riley's group `Γ₅₂(u) ≤ SL(2, R)`**, the image of the `5₂` knot group. -/
def rileyGroup₅₂ {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    Subgroup (Matrix.SpecialLinearGroup (Fin 2) R) :=
  (rileyHolonomy₅₂ hu).range

instance {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) : Countable (rileyGroup₅₂ hu) := by
  haveI := countable_presentedGroup ({fiveTwoRelator} : Set (FreeGroup (Fin 2)))
  have : Countable (Set.range (rileyHolonomy₅₂ hu)) := (Set.countable_range _).to_subtype
  exact this

end QOU.Core.RileyKnotGroups
