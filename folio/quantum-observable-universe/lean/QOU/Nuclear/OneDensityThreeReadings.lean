import Mathlib.Tactic

/-!
# One nuclear density, read by Coulomb, the shell term and the Pauli ladder

Audit `docs/audits/2026-12-07-one-density-three-radii.md`; probe
`computations/probes/one_density_three_radii/` (preregistered before code). Issue #12686.

The production binding row reads a radius `R = c·λ̄_π·A^{1/3}` in three terms with three different
coefficients `c` (Coulomb `q₀²`, shell term `1`, ladder `c_fcc`). A length enters the Coulomb term to
the power `−1` and the two kinetic terms (shell depth, ladder spacing) to the power `−2`, so a change of
`c` is a change of the effective pion mass in that term. One nucleus has one volume.

* `coulomb_scale`, `kinetic_scale` (proved, any commutative ring, division-free): rescaling the
  shared length by `t` divides a `1/R` term by `t` and a `1/R²` term by `t²`. This is the units statement behind the comparison:
  the three-coefficient row is not one density read three ways.
* `OneDensity` (class, **no instance**): the conjecture that every radius-reading term reads one density
  per nucleus, a uniform core of radius `core A` folded with the unit Yukawa kernel of the two-strand
  range `a = λ̄_π/2` (owner-ruled `CrossingStrandBondRangeHypothesis` at two strands). The three terms
  then read three functionals of that one density (self-energy, well profile, local Fermi energy), not
  three radii.
* `OneDensity.shared_core` (proved under the class): the three terms read the same core radius.
* `sq_of_fcc_cube_and_eleven_sixteenths` (proved, integral domain of characteristic 0): the algebraic
  half of `c_fcc² ≠ 11/16`; the archimedean half (`3.14 < π`) is in `QOU/Transcendental/`.

No measured number appears. The core coefficient (the FCC packing `c_fcc`) is the open part.
-/

namespace QOU.Nuclear.OneDensityThreeReadings

variable {K : Type*} [CommRing K]

/-- A Coulomb-type term has `E·R = κ`. Read at the rescaled length `t·R`, the new value `E'` obeys
`(E'·t)·R = E·R`: the term is divided by `t` (division-free form). -/
theorem coulomb_scale (κ R t E E' : K) (h : E * R = κ) (h' : E' * (t * R) = κ) :
    (E' * t) * R = E * R := by
  rw [h, ← h']; ring

/-- A kinetic-type term has `E·R² = κ`. Read at `t·R`, the new value obeys `(E'·t²)·R² = E·R²`:
the term is divided by `t²` (division-free form). -/
theorem kinetic_scale (κ R t E E' : K) (h : E * R ^ 2 = κ) (h' : E' * (t * R) ^ 2 = κ) :
    (E' * t ^ 2) * R ^ 2 = E * R ^ 2 := by
  rw [h, ← h']; ring

/-- Algebraic core of `c_fcc² ≠ 11/16` (the transcendental step is in
`QOU.Transcendental.Nuclear.FccPackingNotElevenSixteenths`). If `32·x·s·c³ = 81` with `s² = 2`
(the FCC coefficient, `x = π`, `s = √2`) and `16·c² = 11`, then `1331·x² = 13122`. -/
theorem sq_of_fcc_cube_and_eleven_sixteenths {D : Type*} [CommRing D] [IsDomain D] [CharZero D]
    (c x s : D) (hs : s ^ 2 = 2) (hc : 32 * x * s * c ^ 3 = 81) (h : 16 * c ^ 2 = 11) :
    1331 * x ^ 2 = 13122 := by
  have key : (2048 : D) * (1331 * x ^ 2 - 13122) = 0 := by
    linear_combination (-2048 * x ^ 2 * (256 * c ^ 4 + 176 * c ^ 2 + 121)) * h
      + (-4096 * 1024 * x ^ 2 * c ^ 6) * hs + (4096 * (32 * x * s * c ^ 3 + 81)) * hc
  have h2048 : (2048 : D) ≠ 0 := by exact_mod_cast (by norm_num : (2048 : ℕ) ≠ 0)
  have := (mul_eq_zero.mp key).resolve_left h2048
  linear_combination this

/-- **Conjecture (no instance).** One density per nucleus: a uniform core of radius `core A`, folded
with the unit Yukawa kernel of range `a`, `2a = λ̄_π`. The Coulomb self-energy, the shell well and
the ladder's local Fermi energy are all functionals of this one density, so each reads the same
core radius. The lengths and the three radii are parameters, so an instance is a claim about the
radii the three terms use, not a choice of them (2026-12-07, issue #12798). -/
class OneDensity (K : Type*) [CommRing K] (lamPi a : K) (core coulombRadius shellRadius
    ladderRadius : ℕ → K) : Prop where
  range : 2 * a = lamPi
  coulomb_reads : ∀ A, coulombRadius A = core A
  shell_reads : ∀ A, shellRadius A = core A
  ladder_reads : ∀ A, ladderRadius A = core A

/-- Under the conjecture the three terms read one radius. -/
theorem OneDensity.shared_core {lamPi a : K} {core coulombRadius shellRadius ladderRadius : ℕ → K}
    [h : OneDensity K lamPi a core coulombRadius shellRadius ladderRadius] (A : ℕ) :
    coulombRadius A = shellRadius A ∧ shellRadius A = ladderRadius A := by
  refine ⟨?_, ?_⟩
  · rw [h.coulomb_reads, h.shell_reads]
  · rw [h.shell_reads, h.ladder_reads]

end QOU.Nuclear.OneDensityThreeReadings
