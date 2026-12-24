import Mathlib.Tactic

/-!
# The Pauli-ladder spacing `3·A·d_A = 8·ε` is the Weyl count of a three-dimensional gas

Target: the field `spacing_eq` of `QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing`. A pure
algebraic reduction; no test is run.

A species of `A/2` nucleons fills `A/4` doubly occupied levels. Suppose the number of levels below
momentum `k` is `N = C·k³` (three dimensions) and the level energy is `ε = u·k²` (quadratic
dispersion). The chain rule gives the level density `N' = dN/dε` as `N'·(2uk) = 3Ck²`, and the
ladder spacing at the top level is `d = 1/N'`. Then:

* `euler_of_cubic_count` (proved, any commutative ring, division-free): `2·ε·N' = 3·N`, the Euler
  relation of a count homogeneous of degree `3/2` in the energy;
* `spacing_of_euler` (proved): with `4N = A` and `d·N' = 1`, `d·(3A) = 8ε`;
* `spacing_of_weyl` (proved): the two together, the form of `FermiSpacing.spacing_eq`.

So the numerals `3` and `8` in `FermiSpacing` are forced by (dimension 3) × (quadratic dispersion)
× (two spin states per level, two species). What stays a premise of `FermiSpacing` is (a) one `ε`
common to all nuclei, which holds when the density is `A`-independent (the `OneDensity` /
`SiteSpacingPairDensityMean` question), and (b) `correction_eq`, that the missing binding is the
two-species ladder energy. No measured number appears.
-/

namespace QOU.Nuclear.FermiSpacingFromWeylCount

variable {R : Type*} [CommRing R]

/-- A count cubic in `k` with energy quadratic in `k` obeys `2·ε·N' = 3·N`. -/
theorem euler_of_cubic_count (C u k ε N N' : R) (hN : N = C * k ^ 3) (hε : ε = u * k ^ 2)
    (hchain : N' * (2 * u * k) = 3 * C * k ^ 2) : 2 * ε * N' = 3 * N := by
  linear_combination (2 * N') * hε - 3 * hN + k * hchain

/-- The Euler relation, `A/4` levels and `d = 1/N'` give `d·(3A) = 8ε`. -/
theorem spacing_of_euler (A ε N N' d : R) (hEuler : 2 * ε * N' = 3 * N) (hcount : 4 * N = A)
    (hd : d * N' = 1) : d * (3 * A) = 8 * ε := by
  linear_combination (-3 * d) * hcount + (-4 * d) * hEuler + (8 * ε) * hd

/-- The Weyl count of a three-dimensional gas with quadratic dispersion, `A/4` levels per species
and the spacing `d = 1/N'` at the top level, gives `FermiSpacing`'s spacing law. -/
theorem spacing_of_weyl (A C u k ε N N' d : R) (hN : N = C * k ^ 3) (hε : ε = u * k ^ 2)
    (hchain : N' * (2 * u * k) = 3 * C * k ^ 2) (hcount : 4 * N = A) (hd : d * N' = 1) :
    d * (3 * A) = 8 * ε :=
  spacing_of_euler A ε N N' d (euler_of_cubic_count C u k ε N N' hN hε hchain) hcount hd

end QOU.Nuclear.FermiSpacingFromWeylCount
