import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Module.Prod

/-!
# Length is a unit times a pure number (dimensional analysis, issue #13878)

Scope (a). No measured value enters. Exponents are integers (dimension vectors in the order
mass, length, time); the ring statement is over a generic commutative ring.

* **Proved (`length_exponents_unique`).** A product `hbar^a c^b m^d` has dimension of a length
  exactly when `(a, b, d) = (1, -1, -1)` (the Compton length). `hbar = M L^2 T^-1`,
  `c = L T^-1`, `m = M`.
* **Proved (`length_with_energy`).** Adjoining an energy `eps` (dimension `M L^2 T^-2`, for
  example `m c^2` times a pure number) adds nothing: `hbar^a c^b m^d eps^e` is a length iff
  `a = 1`, `b = -1 - 2e`, `d = -1 - e`, i.e. the Compton length times `(eps/(m c^2))^e`, a
  dimensionless factor. So `eps` rescales the unit and fixes no new one.
* **Proved (`len_eq_unit_mul`).** If a length function is homogeneous of degree one in its unit,
  then `len u q = u * len 1 q`: one unit times a function of `q` alone.
* **Hypothesis class (`LengthIsUnitTimesPureNumberOf`)**: that a given bond length, as a function
  of the unit and of the pure data `q`, is homogeneous of degree one. It is a physical reading
  (a length changes in proportion with its unit), not an instance-free open problem; the class
  records exactly what the dimensional claim needs, and it does not say which pure number `f q` is.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.LengthDimensionalAnalysis

/-- `hbar^a c^b m^d` has the dimension of a length iff it is the Compton length. -/
theorem length_exponents_unique (a b d : ℤ) :
    (a + d = 0 ∧ 2 * a + b = 1 ∧ -a - b = 0) ↔ (a = 1 ∧ b = -1 ∧ d = -1) := by
  omega

/-- With an energy adjoined, the length condition leaves only the dimensionless
`(eps/(m c^2))^e` freedom. -/
theorem length_with_energy (a b d e : ℤ) :
    (a + d + e = 0 ∧ 2 * a + b + 2 * e = 1 ∧ -a - b - 2 * e = 0) ↔
      (a = 1 ∧ b = -1 - 2 * e ∧ d = -1 - e) := by
  omega

variable {R : Type*} [CommRing R]

/-- A length function of a unit `u` and pure data `q`, homogeneous of degree one in `u`. -/
class LengthIsUnitTimesPureNumberOf (len : R → R → R) : Prop where
  homogeneous : ∀ k u q : R, len (k * u) q = k * len u q

theorem len_eq_unit_mul (len : R → R → R) [LengthIsUnitTimesPureNumberOf len] (u q : R) :
    len u q = u * len 1 q := by
  have h := LengthIsUnitTimesPureNumberOf.homogeneous (len := len) u 1 q
  simpa using h

/-- **Every item of the one-length-unit page.** With the dimensions `hbar = M L² T⁻¹`, `c = L T⁻¹`,
`m = M` and `ε = M L² T⁻²`, written as exponents of `(M, L, T)`:
(a) `hbar^a c^b m^d` is a length if and only if it is `hbar/(m c)`;
(b) `hbar^a c^b m^d ε^e` is a length if and only if it is `(hbar/(m c)) (ε/(m c²))^e`;
(c) a function `ℓ(u, q)` with `ℓ(k u, q) = k ℓ(u, q)` is `u ℓ(1, q)`. -/
theorem length_unit_every_item :
    (∀ a b d : ℤ, a • ((1 : ℤ), (2 : ℤ), (-1 : ℤ)) + b • ((0 : ℤ), (1 : ℤ), (-1 : ℤ)) +
        d • ((1 : ℤ), (0 : ℤ), (0 : ℤ)) = (0, 1, 0) ↔ a = 1 ∧ b = -1 ∧ d = -1) ∧
    (∀ a b d e : ℤ, a • ((1 : ℤ), (2 : ℤ), (-1 : ℤ)) + b • ((0 : ℤ), (1 : ℤ), (-1 : ℤ)) +
        d • ((1 : ℤ), (0 : ℤ), (0 : ℤ)) + e • ((1 : ℤ), (2 : ℤ), (-2 : ℤ)) = (0, 1, 0) ↔
        a = 1 ∧ b = -1 + e * -2 ∧ d = -1 + e * -1) ∧
    ∀ {R : Type*} [CommRing R] (len : R → R → R), (∀ k u q, len (k * u) q = k * len u q) →
      ∀ u q, len u q = u * len 1 q := by
  refine ⟨fun a b d => ?_, fun a b d e => ?_, fun len h u q => by simpa using h u 1 q⟩
  · simp only [Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
    omega
  · simp only [Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
    omega

end QOU.FluidDynamics.LengthDimensionalAnalysis
