import Mathlib.Algebra.Field.Defs

/-!
# Kinematic inertia versus holonomy mass: the conditional equivalence

Hypothesis-level class (no instance, no derivation of the holonomy mass).
Fields (a)-(c): (a) a dispersion with a stated curvature at rest,
(b) the energy-unit convention U-1 (a named choice, not derived), (c) `cq` as the
velocity unit, `cq * (q - 1) = 1`. Generic field, no ordering, no archimedean
construct (§7c).
-/

namespace QOU.Observations

/-- Premises for the equivalence of kinematic inertia (dispersion curvature at
rest) with a holonomy mass `mHol`, over a generic field. -/
class KinematicInertiaPremises (K : Type*) [Field K] (q : K) where
  /-- (c) the velocity unit `cq = 1/(q-1)`. -/
  cq : K
  cq_mul : cq * (q - 1) = 1
  /-- rest energy `e0` (energy unit fixed by the convention in (b)). -/
  e0 : K
  /-- (b) convention U-1: the electron weight `q(q-1)` converts `e0` to the
  mass scale; a named choice, not derived. -/
  eU : K
  eU_def : eU = q * (q - 1)
  /-- the holonomy mass, taken as given. -/
  mHol : K
  /-- (a) quadratic dispersion near rest: `E(v) = e0 + e2 v^2`, curvature `e2`. -/
  e2 : K
  /-- the causal-cone mass shell `(1 - (q-1)^2 v^2) E^2 = e0^2` has the
  stated second-order coefficient, `2 e2 = (q-1)^2 e0` (first-order expansion of the shell). -/
  shell_curvature : 2 * e2 = (q - 1) ^ 2 * e0

/-- Under the premises the kinematic inertia `2 e2` equals `mHol` iff
`(q-1)^2 e0 = mHol`. Hypothesis-level: it restates the premise. -/
theorem kinematic_eq_holonomy_iff {K : Type*} [Field K] {q : K}
    (P : KinematicInertiaPremises K q) :
    2 * P.e2 = P.mHol ↔ (q - 1) ^ 2 * P.e0 = P.mHol := by
  rw [P.shell_curvature]

end QOU.Observations
