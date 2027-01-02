import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.CrossRatioParam
import QOU.Core.QuaternionPoincareExtension
import QOU.Core.SlTwoEntries
import QOU.Core.VectorAction

/-!
# Glued ideal simplices in `ℍ³/Γ`

Every ideal simplex has four different vertices on the sphere at infinity, given by vectors in `ℂ²`. The faces are glued by elements of `Γ`. The
simplices can be flat, or can have the opposite orientation, so the shape parameters are any complex numbers except `0` and `1`.

Archimedean step: T3 DevelopedGluing.shape_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.MobiusDivisionRing Equiv
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries QOU.Core.VectorAction

variable {n : ℕ} {G : Gluing n}

/-- **Ideal simplices that are glued as `G` says, developed with the group `Γ`.** Nothing is assumed on the orientation of the simplices, and they
can be flat. -/
structure DevelopedGluing (G : Gluing n) (Γ : Subgroup SL2C) where
  /-- The ideal vertices of the simplices. -/
  U : Fin n → Fin 4 → Fin 2 → ℂ
  /-- The four vertices of a simplex are different. -/
  ne : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0
  /-- The elements that glue the faces. -/
  γ : Fin n → Fin 4 → Γ
  cross : ∀ i k a, a ≠ k → ∃ c : ℂ, act (γ i k : SL2C) (U i a) = c • U (G.partner i k).1 (G.perm i k a)
  /-- The shape parameters multiply to `1` around every edge. -/
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → exp (edgeSum G (logParam fun i => crossRatio (U i)) φ) = 1
  /-- Every vertex is fixed by an element of `Γ` that is not trivial. -/
  stab : ∀ i a, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) (U i a) = c • U i a

variable {Γ : Subgroup SL2C}

/-- The shape parameters. -/
noncomputable def DevelopedGluing.shape (T : DevelopedGluing G Γ) (i : Fin n) : ℂ := crossRatio (T.U i)

/-- **The shape parameters at the edges are cross ratios of the vertices.** -/
theorem DevelopedGluing.shape_eq (T : DevelopedGluing G Γ) (i : Fin n) :
    (T.shape i ≠ 0 ∧ T.shape i ≠ 1) ∧ ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → exp (logParam T.shape (edgeKey (edgeFlag (i, σ)))) *
      (br (T.U i (σ 1)) (T.U i (σ 2)) * br (T.U i (σ 0)) (T.U i (σ 3))) =
        br (T.U i (σ 1)) (T.U i (σ 3)) * br (T.U i (σ 0)) (T.U i (σ 2)) :=
  crossRatio_eq T.ne i

end QOU.HyperbolicVolume.Neumann
