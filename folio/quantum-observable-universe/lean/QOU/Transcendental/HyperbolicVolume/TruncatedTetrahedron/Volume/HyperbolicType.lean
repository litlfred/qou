import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.HyperbolicType.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.HyperbolicType.IsAnglesOfHyperbolic
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.HyperbolicType.IsHyperbolicTypeCombine

/-!
# Colours of hyperbolic type

Colours of hyperbolic type form a convex set that contains `(1/2, …, 1/2)`, and `|2π(θ - 1/2)|` are
the dihedral angles of a truncated tetrahedron.

The other steps are in the modules of `HyperbolicType/`, one theorem in each.

Archimedean step: T3 isHyperbolicType_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real

/-- Six equal colours near `1/2` are of hyperbolic type. -/
theorem isHyperbolicType_const {c : ℝ} (h1 : 1 / 3 < c) (h2 : c < 2 / 3) :
    IsHyperbolicType fun _ => c :=
  ⟨fun _ => ⟨by linarith, by linarith⟩, fun i => by
    rw [Fin.sum_univ_three]
    exact ⟨by linarith, by linarith, fun _ => ⟨by linarith, by linarith⟩⟩⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
