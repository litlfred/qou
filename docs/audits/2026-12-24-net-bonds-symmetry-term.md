# The symmetry term when the bond energies already include motion (2026-12-24)

Bean `qou-o16c`; issue #18350. Follows `2026-12-24-finer-spacing.md`. Premise: the owner's ruling of 2026-12-24, 07:09:53Z, that the nuclear bond
energies are net. It is a working conjecture. Nothing is run
against data, nothing is wired, no parameter is chosen.

## Result

The coefficient of `(N − Z)²/A` in uniform matter depends on how much motion each bond holds. The ruling does not say, and equal shares are not what
the model's bond law gives.

| Share of the motion in a bond | Coefficient (MeV) | Status |
|---|---|---|
| The same in every bond | 17.8 | assumption, not supported by the bond law |
| **As in an isolated pair with the model's bond law** (about the square root of the strength) | **22.2 to 22.3** | **borrowed from one pair; not a derivation** |
| In proportion to strength | 26.3 | assumption |
| Production, `2 a_kin` | 23.4 | second half not derived |

So the part of production's coefficient without a source is 5.5 MeV with equal shares and about 1.1 MeV with the pair rule. Nothing was scored
against data with the pair rule.

## The pieces, with equal shares

1. **Motion.** Filling levels separately for neutrons and protons changes the energy by `a_kin (N − Z)²/A`, `a_kin = ε_F/3` = 11.67 MeV at
   `r₀ = 1.172 fm` (`PauliKineticSymmetryShape.lean`). The energy of motion at `N = Z`, `3ε_F/5` = 21.0 MeV per nucleon, is inside the bonds and is
   not added.
2. **Bonds.** In a uniform mixture only the difference between unlike and like bonds depends on `N − Z` (`mixture_energy`). If the same motion energy
   was taken out of every bond, that difference is unchanged (`uniform_share`). So the bond part stays 6.16 MeV.
3. **Density.** Letting the density adjust to `N − Z` changes the energy only at order `((N − Z)/A)⁴` (`relaxed_energy`). It cannot supply the
   missing part.

These statements are in `QOU/Nuclear/NetBondSymmetryTerm.lean`, over any commutative ring.

The equal-share value is the row "Kinetic `D²` + bonds" of `2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`: binding 1.35 %, beta 30.4 %,
alpha 16.7 %, against production's 0.54, 12.0 and 17.9 %.

## Do all bonds hold the same motion?

**No, not in the model's bond law.** Like and unlike bonds are traces of the same braid word with different weights
(`_k2_slot1_balls` in `computations/tetrahedral_3d_simplicial_binding.py`), at one length `d`, with one radial law `−V₀ e^{−2r/λ̄_π}` (premise B1).
They differ in strength only. For one isolated pair the lowest state is known in closed form (Bessel functions). Its motion energy grows as
`strength^s`, with `s` = 0.52 to 0.53 at the model's pair energies, between 1/2 for a weak and 2/3 for a strong bond. Equal shares would need `s = 0`.
Production's value would need `s` = 0.655.

If unlike bonds hold `e` more motion than like bonds, the attraction behind them has `e` more dependence on `N − Z` (`unequal_share`). To first order,
the coefficient is `17.8 + 8.4 s`.

Preregistered in `computations/probes/bond_motion_share/`, before the run; G1 to G3 held. Not blind: the limits of `s` and the value that production
needs were known.

**Why this is not yet a derivation:**

- **The size is wrong.** Six isolated pairs per nucleon would move with 42 to 71 MeV, and nucleons at this density with 21.0 MeV. Only the growth
  `s` is taken from the pair.
- **The rule is applied to cells too.** Triangles, tetrahedra and octahedra supply most of the 6.16 MeV. For them the rule is assumed.
- **Exclusion points the other way.** Motion in a gas of levels comes from exclusion among like nucleons. Written as a sum over pairs, it is
  `14ε_F/15` for like and `4ε_F/15` for unlike pairs. If the bonds held that motion, `a_kin` would be counted already and only 6.2 MeV would remain.
  The ruling, which adds the change of motion to the bonds, excludes this reading.
- **Free motion is assumed.** Hopping between the sites gives 4.8 MeV instead of `a_kin` = 11.7.

## Earlier derivation of production's second half

`computations/probes/bulk_terms_site_geometry/RESULTS.md` §18 (arm L1) finds 13.0 MeV for that half from a contact force that acts equally on every
pair allowed to touch. It uses the same idea, `a_vol + 3ε_F/5` as the attraction, so it fits the ruling's bookkeeping. But it needs like
bonds half as strong as unlike bonds on average. The model's ratio is 0.788. So that derivation does not use the model's own bonds.

## What would close the gap

The motion energy of a like and an unlike pair inside the nucleus, at this density and with exclusion, from the same bond law. That needs the two-body
problem in the medium instead of the isolated pair.

## Literature

The kinetic coefficient `ε_F/3` is the textbook Fermi-gas result (Bethe and Bacher 1936). The split of the symmetry energy into a kinetic and a
potential part was reviewed in the probe above, §16. No new source was used.
