import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Det4EqZeroOfPlane

/-!
# The truncated tetrahedron as a sum of signed cones: `apex_flat`

A step of `Pointwise.lean`.

Archimedean step: T3 apex_flat
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

/-- Four points in a face: the cones over them cancel. -/
theorem apex_flat {p : H3} (hp : ∀ a b c d : Pt, coneSign ![pts K s a, pts K s b, pts K s c,
      pts K s d] p = bd (apex K s q p) a b c d) {i j k l : Fin 4}
    (h : d4 (K i) (K j) (K k) (K l) ≠ 0) :
    ∀ a ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ b ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ c ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ d ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
      apex K s q p b c d - apex K s q p a c d + apex K s q p a b d - apex K s q p a b c = 0 := by
  intro a ha b hb c hc d hd
  refine (hp a b c d).symm.trans (coneSign_eq_zero (det4_eq_zero_of_plane h fun m => ?_) p)
  fin_cases m
  exacts [ha, hb, hc, hd]

end QOU.HyperbolicVolume.TruncatedTetrahedron
