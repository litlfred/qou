import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.EntryEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MfderivClmRow

/-!
# The derivatives of the matrix entries

Archimedean step: T3 SU2Sphere.dEntry_eq
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- The derivative at `u` of the matrix entry `(i, j)`. -/
noncomputable def dEntry (u : SU₂) (i j : Fin 2) : TangentSpace (𝓡 3) u →L[ℝ] ℂ :=
  mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => h.1 i j) u

theorem dEntry_eq (u : SU₂) (ζ : TangentSpace (𝓡 3) u) (i j : Fin 2) :
    dEntry u i j ζ =
      entryMap i j (mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun h : SU₂ => (homeo h : ℂ²)) u ζ) := by
  rw [dEntry, funext fun h : SU₂ => entry_eq h i j]
  exact mfderiv_clm_row _ u ζ

end SU2Sphere
