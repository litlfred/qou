import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.HasIntAdd
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.HasIntNeg

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: `hasInt_surface`

A step of `Integral.lean`.

Archimedean step: T3 hasInt_surface
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

variable {T : H3 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}
  {t : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}

theorem hasInt_surface (h : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
    HasInt (fun p => T p a b c) (t a b c)) : HasInt (fun p => surface (T p)) (surface t) :=
  surface_rel (T := fun a b c p => T p a b c) HasInt.add HasInt.neg h

end QOU.HyperbolicVolume.TruncatedTetrahedron
