import QOU.Transcendental.Nuclear.FiveTwoCollisionExact.CollisionEqArccos

/-!
# The 5₂ saddle-pair collision, in exact form (bean qou-sdx2, milestone qou-sdx0)

`FiveTwoEnvelopeInstance` proves that the complex pair of 5₂ saddles collides
exactly once on the arc `φ ∈ (0, π)` (`exists_collision`, `pairDisc_eq_zero_unique`),
and until now named the place only by a grid value of `cos φ₀`. Here is the exact
form.

The quartic `E t = t⁴ − 2t³ + 7t² − 6t + 1` that `pairDisc` reduces to is a
quadratic in `w = t² − t`: `E = w² + 6w + 1`. So on the collision `w = 2√2 − 3`,
i.e. `t(1 − t) = (√2 − 1)²`, and the branch `t ≥ 1/2` is

    t* = (1 + √(8√2 − 11)) / 2.

The unit cubic `t³ − 2ct² + (2c+1)t − 1 = 0` is linear in `c`, which gives

    cos φ₀ = c* = (3 − (5 + 4√2)·√(8√2 − 11)) / 4,

a root of `16c⁴ − 48c³ + 28c² + 12c − 31` (dihedral Galois group, field
`ℚ(√2, √(8√2 − 11))`). Hence `φ₀ = arccos c*`. Nothing numeric is used.

Archimedean step: T2 pairDisc_arccos_collCos

The earlier statements of this file are a chain of modules under
`FiveTwoCollisionExact/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real

/-- The collision exists and sits at `arccos c*`. -/
theorem pairDisc_arccos_collCos : pairDisc (Real.arccos collCos) = 0 := by
  obtain ⟨c, hc, hcz⟩ := exists_collision
  rwa [← collision_eq_arccos hc hcz]

end QOU.QBeta.FiveTwoDeformedSaddle
