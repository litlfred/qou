import QOU.Nuclear.OneRadiusLawMoments

/-!
# The nuclear charge surface is the strand-pair Yukawa fold (conjecture, no instance)

Owner card 2026-12-05 10:41Z ("Add a Lean class, then wire"), bean `qou-fcct`, issue #11816,
PR #11829. Audit `docs/audits/2026-12-05-surface-width-from-strand-pair.md`.

The charge density of a nucleus is the FCC core folded with a unit Yukawa kernel whose range `a`
is the range of a production bond, which is carried by one strand pair: `2·a = lam`
(`QOU.Nuclear.StrandPairBondRange.pair_range`, under the owner-ruled
`CrossingStrandBondRangeHypothesis`). A unit Yukawa kernel of range `a` has second moment
`6·a²` (Krappe–Nix–Sierk 1979; FRDM, Möller–Nix–Myers–Swiatecki 1995). That the *charge* surface
is this fold — the same range as the bond, with the Yukawa shape — is the conjecture; it is not
derived. `ChargeSurfaceIsStrandPairFold` is a primary conjecture with no instance; any scorecard
row using it is Conditional on this class and must not be labelled Derived.

Consequences proved here (pure algebra, no measured value, no `q₀`):

* `two_mul_surface_moment`: the surface second moment is `s = (3/2)·lam²`, written
  division-free as `2·s = 3·lam²`;
* `eqRadiusSq_fold`: the rms-equivalent sharp radius of the folded density is
  `Q² = R₀² + (5/2)·lam²` for every core radius `R₀`;
* `eqRadiusSq_fold_sub_core`: so the surface term of `Q²` is `(5/2)·lam²`, the same for every nucleus.

The exact Coulomb energy of the fold (used by the scorecard row) is computed in
`computations/probes/surface_width_from_strands/`; the rms-equivalent form here is its first-order
moment and is not claimed to equal it.
-/

namespace QOU.Nuclear.ChargeSurfaceStrandPairFold

open QOU.Nuclear.OneRadiusLawMoments

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the charge surface profile is the unit Yukawa of the
strand-pair bond range. `lam` is the one-strand range, `a` the profile range, `s` the profile's
second moment. -/
class ChargeSurfaceIsStrandPairFold (lam a s : K) : Prop where
  /-- The profile range is the strand-pair bond range `lam / 2`. -/
  range_pair : 2 * a = lam
  /-- The profile is a unit Yukawa kernel, whose second moment is `6·a²`. -/
  moment_yukawa : s = 6 * a ^ 2

section Conditional

variable {lam a s : K} [h : ChargeSurfaceIsStrandPairFold lam a s]
include h

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The surface second moment is `(3/2)·lam²`. -/
theorem two_mul_surface_moment : 2 * s = 3 * lam ^ 2 := by
  rw [h.moment_yukawa, ← h.range_pair]; ring

/-- The rms-equivalent radius of the folded density: `Q² = R₀² + (5/2)·lam²`. -/
theorem eqRadiusSq_fold (R₀ : K) : eqRadiusSq R₀ s = R₀ ^ 2 + (5 / 2) * lam ^ 2 := by
  rw [eqRadiusSq_eq, h.moment_yukawa, ← h.range_pair]; ring

/-- The surface term of `Q²` is `(5/2)·lam²` for every nucleus. -/
theorem eqRadiusSq_fold_sub_core (R₀ : K) :
    eqRadiusSq R₀ s - R₀ ^ 2 = (5 / 2) * lam ^ 2 := by
  rw [eqRadiusSq_fold (lam := lam) (a := a) R₀]; ring

/-- The surface term is positive whenever the range is nonzero. -/
theorem surface_moment_pos (hlam : lam ≠ 0) : 0 < s := by
  rw [h.moment_yukawa]
  have ha : a ≠ 0 := by
    intro ha0; apply hlam; rw [← h.range_pair, ha0, mul_zero]
  positivity

end Conditional

end QOU.Nuclear.ChargeSurfaceStrandPairFold
