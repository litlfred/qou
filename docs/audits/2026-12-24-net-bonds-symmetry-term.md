# The symmetry term when the bond energies already include motion (2026-12-24)

Bean `qou-o16c`; issue #18350. Follows `2026-12-24-finer-spacing.md`. Premise: the owner's ruling of 2026-12-24, 07:09:53Z, that the nuclear bond
energies are net. It is a working conjecture. This is a calculation on paper from numbers already in the repository, not a new test: nothing is run
against data, nothing is wired, no parameter is chosen.

## Result

Under the ruling, the coefficient of `(N − Z)²/A` in uniform matter is **17.8 MeV**: 11.7 from the change of motion and 6.2 from the bonds.
Production uses `2 a_kin` = 23.3 MeV. The first half of that is the change of motion. The second half is 11.7 MeV, and the bonds supply 6.2 of it.
So **5.5 MeV of production's coefficient has no derivation** under the ruling.

This is the row "Kinetic `D²` + bonds" of `2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`, already scored there: binding 1.35 %, beta
30.4 %, alpha 16.7 %, against production's 0.54, 12.0 and 17.9 %. That row and this value describe one state, the uniform mixture.

## Why the pieces are what they are

1. **Motion.** Filling levels separately for neutrons and protons changes the energy by `a_kin (N − Z)²/A`, `a_kin = ε_F/3` = 11.67 MeV at
   `r₀ = 1.172 fm` (`PauliKineticSymmetryShape.lean`). The energy of motion at `N = Z`, `3ε_F/5` = 21.0 MeV per nucleon, is inside the bonds and is
   not added.
2. **Bonds.** In a uniform mixture only the difference between unlike and like bonds depends on `N − Z` (`mixture_energy`). If the same motion energy
   was taken out of every bond, that difference is unchanged (`uniform_share`). So the bond part stays 6.16 MeV.
3. **Density.** Letting the density adjust to `N − Z` changes the energy only at order `((N − Z)/A)⁴` (`relaxed_energy`). It cannot supply the
   missing part.

The three statements are in `QOU/Nuclear/NetBondSymmetryTerm.lean`, over any commutative ring.

## Two places where a premise enters

- **How the motion is shared among the bonds.** Point 2 takes the same amount from every bond. If each bond gave up motion in proportion to its
  strength, the attraction behind the bonds would be 36.4 MeV per nucleon, the bond part would be 14.6 MeV, and the total 26.3 MeV. Production lies
  between the two rules. The ruling says that only the change of motion is added to the bonds, which is the first rule. The model does not derive
  either.
- **Free motion or motion on the sites.** 11.67 MeV is for free motion at this density. Hopping between the sites gives 4.8 MeV instead, and a total
  of 11.0 MeV.

## Earlier derivation of production's second half

`computations/probes/bulk_terms_site_geometry/RESULTS.md` §18 (arm L1) finds 13.0 MeV for that half from a contact force that acts equally on every
pair allowed to touch. It uses the same idea, `a_vol + 3ε_F/5` as the attraction, so it fits the ruling's bookkeeping. But it needs like
bonds half as strong as unlike bonds on average. The model's ratio is 0.788. So that derivation does not use the model's own bonds.

## What would close the gap

A derivation of how the motion energy is shared between like and unlike bonds. That is a statement about the pair bond itself, before any nucleus.

## Literature

The kinetic coefficient `ε_F/3` is the textbook Fermi-gas result (Bethe and Bacher 1936). The split of the symmetry energy into a kinetic and a
potential part was reviewed in the probe above, §16. No new source was used.
