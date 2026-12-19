import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Kinematic inertia versus holonomy mass: the conditional equivalence

Hypothesis-level classes, no instance, no derivation of the holonomy mass. Everything is
stated over a commutative ring `R` (the vacuum ring `End (𝟙_ C)` is one, see
`QOU.PreTranscription.T2VacuumRing`): there is no division. Where a unit is needed it is
carried as a field with its inverse witness (`ui`, `qi`, `ci`).

Premises: (a) a quadratic dispersion with stated curvature, (b) the energy unit convention
U-1 (a named choice, not derived), (c) `c_q = 1/(q-1)` as the velocity unit, written `ci`
with `(q - 1) * ci = 1`.
-/

set_option autoImplicit false

namespace QOU.Observations

/-- Premises for the equivalence of kinematic inertia with a holonomy mass `mHol`. -/
class KinematicInertiaPremises (R : Type*) [CommRing R] (q : R) where
  /-- (c) the velocity unit `c_q = 1/(q-1)`. -/
  ci : R
  ci_mul : (q - 1) * ci = 1
  /-- rest energy. -/
  e0 : R
  /-- the holonomy mass, taken as given. -/
  mHol : R
  /-- (a) quadratic dispersion `E(v) = e0 + e2 v^2` with curvature `e2`. -/
  e2 : R
  /-- the causal-cone mass shell has second-order coefficient `2 e2 = (q-1)^2 e0`. -/
  shell_curvature : 2 * e2 = (q - 1) ^ 2 * e0

/-- Under the premises `2 e2 = mHol` iff `(q-1)^2 e0 = mHol`. Hypothesis-level: it
restates the premise. -/
theorem kinematic_eq_holonomy_iff {R : Type*} [CommRing R] {q : R}
    (P : KinematicInertiaPremises R q) :
    2 * P.e2 = P.mHol ↔ (q - 1) ^ 2 * P.e0 = P.mHol := by
  rw [P.shell_curvature]

/-- (b) convention U-1, a named choice and not derived: `e0 = 1/(q(q-1))`, carried with
inverse witnesses `qi` of `q` and `ci` of `q - 1`. -/
class EnergyUnitU1 (R : Type*) [CommRing R] (q : R) extends KinematicInertiaPremises R q where
  qi : R
  qi_mul : q * qi = 1
  e0_def : e0 = qi * ci

/-- Second premise: the strand-chain symbol in `u` with `q = u * u`, so no square root
appears. The chain mass of one strand is `(q-1) * ui`. -/
class ChainSymbolPremise (R : Type*) [CommRing R] (q : R) where
  u : R
  ui : R
  u_mul : u * ui = 1
  u_sq : u * u = q
  chainOne : R
  chainOne_def : chainOne = (q - 1) * ui

/-- With U-1 the shell inertia of one strand is `(q-1) * qi` (that is `(q-1)/q`). -/
theorem shell_one_eq {R : Type*} [CommRing R] {q : R} (P : EnergyUnitU1 R q) :
    (q - 1) ^ 2 * P.e0 = (q - 1) * P.qi := by
  rw [P.e0_def]
  have h := P.ci_mul
  linear_combination ((q - 1) * P.qi) * h

/-- Over the vacuum ring the chain mass is `u` times the shell inertia: the offset factor
between the two inertia forms is `u` (the square root of `q`), not absorbed silently. -/
theorem chain_eq_u_mul_shell {R : Type*} [CommRing R] {q : R}
    (P : EnergyUnitU1 R q) (C : ChainSymbolPremise R q) :
    C.chainOne = C.u * ((q - 1) ^ 2 * P.e0) := by
  rw [shell_one_eq P, C.chainOne_def]
  have h1 := C.u_mul
  have h2 := C.u_sq
  have h3 := P.qi_mul
  -- ui = u * qi : from q * qi = 1, q = u*u, u*ui = 1
  have key : C.ui = C.u * P.qi := by
    linear_combination (-C.ui) * h3 + (-(C.ui * P.qi)) * h2 + (P.qi * C.u) * h1
  rw [key]
  ring


/-! ### Inverse audit: relational forms with no inverse of `q` or `q - 1`

`e0` is only ever needed through `q * (q - 1) * e0 = 1`; `qi` and `ci` are derived, not
premises. -/

/-- Shell inertia of one strand, relational form: `q * ((q-1)^2 * e0) = q - 1`. -/
theorem shell_one_rel {R : Type*} [CommRing R] {q e0 : R}
    (h : q * (q - 1) * e0 = 1) : q * ((q - 1) ^ 2 * e0) = q - 1 := by
  linear_combination (q - 1) * h

/-- Chain mass of one strand, relational form: `u * chainOne = q - 1`. -/
theorem chain_one_rel {R : Type*} [CommRing R] {q : R} (C : ChainSymbolPremise R q) :
    C.u * C.chainOne = q - 1 := by
  rw [C.chainOne_def]
  linear_combination (q - 1) * C.u_mul

end QOU.Observations
