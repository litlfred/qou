import QOU.Transcendental.MathlibExt.HermitianGrowth
import QOU.Transcendental.MathlibExt.PullbackGrowth

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 1 of 11: `act_scalarUnit`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.act_scalarUnit`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

/-- A positive smooth function on the cone that is multiplicative along the action of the units, and
that maps the scalars to themselves. -/
structure HomogeneousFunction where
  /-- The function. -/
  toFun : Herm A → ℝ
  contDiffOn : ContDiffOn ℝ ∞ toFun (cone A)
  pos : ∀ y ∈ cone A, 0 < toFun y
  act : ∀ (g : Aˣ), ∀ y ∈ cone A, toFun ((action A).act g y) = toFun ((action A).act g 1) * toFun y
  smul_one : ∀ r : ℝ, 0 < r → toFun (r • 1) = r

variable {A}

/-- A positive real number acts on the cone as the multiplication by it. -/
noncomputable def scalarUnit (r : ℝ) (hr : 0 < r) : Aˣ :=
  Units.map (algebraMap ℝ A) (Units.mk0 (√r) (Real.sqrt_pos.2 hr).ne')

theorem act_scalarUnit {r : ℝ} (hr : 0 < r) (y : Herm A) :
    (action A).act (scalarUnit r hr) y = r • y := by
  refine Subtype.ext ((coe_sandwich _ _).trans ?_)
  change algebraMap ℝ A √r * (y : A) * star (algebraMap ℝ A √r) = r • (y : A)
  rw [← algebraMap_star_comm, star_trivial, ← Algebra.commutes, ← mul_assoc, ← map_mul,
    Real.mul_self_sqrt hr.le, Algebra.smul_def]

end MathlibExt.HermitianSquares
