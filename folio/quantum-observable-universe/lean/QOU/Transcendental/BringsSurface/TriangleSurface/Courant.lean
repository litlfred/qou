import QOU.Transcendental.BringsSurface.TriangleSurface.Statement

/-!
# Courant's nodal domain theorem for the first eigenvalue

This is a statement, not a proof.

-- Ref: [courant-hilbert1953] R. Courant, D. Hilbert, Methods of Mathematical Physics, Vol. 1.
-- Ref: [cheng1976] S. Y. Cheng, Eigenfunctions and nodal sets.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane
open scoped MatrixGroups

/-- `Λ \ ℍ` is **a closed hyperbolic surface**: `Λ` contains `-1`, only `1` and `-1` in it have
fixed points, it acts properly discontinuously, and some compact set meets every orbit. -/
def IsSurfaceGroup (Λ : Subgroup SL(2, ℝ)) : Prop :=
  -1 ∈ Λ ∧ (∀ g ∈ Λ, ∀ z : ℍ, g • z = z → g = 1 ∨ g = -1) ∧
    (∀ K : Set ℍ, IsCompact K → {g | g ∈ Λ ∧ ∃ z ∈ K, g • z ∈ K}.Finite) ∧
    ∃ K : Set ℍ, IsCompact K ∧ ∀ z, ∃ g ∈ Λ, g • z ∈ K

/-- The component of `z` in the set where `f` does not vanish. -/
def nodalDomain (f : ℍ → ℝ) (z : ℍ) : Set ℍ := connectedComponentIn {x | f x ≠ 0} z

/-- **Courant's nodal domain theorem for the first eigenvalue.** On a closed hyperbolic surface,
the set where an eigenfunction for the first positive eigenvalue does not vanish has exactly two
connected components. On `ℍ` this says that its components form exactly two orbits of `Λ`. -/
def CourantTwoDomains : Prop :=
  ∀ Λ : Subgroup SL(2, ℝ), IsSurfaceGroup Λ → ∀ l : ℝ, IsFirstEigenvalue Λ l →
    ∀ f, IsEigenfunction Λ l f → ∃ a b : ℍ, f a ≠ 0 ∧ f b ≠ 0 ∧
      (∀ g ∈ Λ, nodalDomain f (g • a) ≠ nodalDomain f b) ∧
      ∀ x, f x ≠ 0 → ∃ g ∈ Λ, nodalDomain f (g • x) = nodalDomain f a ∨
        nodalDomain f (g • x) = nodalDomain f b

end QOU.BringsSurface.TriangleSurface
