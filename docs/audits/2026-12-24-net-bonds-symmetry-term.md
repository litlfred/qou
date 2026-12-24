# The symmetry term when the bond energies already include motion (2026-12-24)

Bean `qou-o16c`; issue #18350. Follows `2026-12-24-finer-spacing.md`. Premise: the owner's ruling of 2026-12-24, 07:09:53Z, that the nuclear bond
energies are net. It is a working conjecture. Nothing is run against data, nothing is wired, no parameter is chosen.

**Status, later the same day: not a derivation.** The values below differ by the rule for which nucleons share a bond, and nothing in the model fixes
it. The assumptions are listed in `2026-12-24-symmetry-term-assumptions.md`.

## Result

The coefficient of `(N − Z)²/A` in uniform matter depends on how much motion each bond holds.

| Picture | Coefficient (MeV) | Status |
|---|---|---|
| **Inside the nucleus, bonds and cells at the neighbour distance** | **16.9** | **production's counting; first order** |
| The same, with the fillings of the levels held fixed | 17.8 | approximation |
| Inside the nucleus, bond law spread over all distances, all pairs | 15.9 | needs premise B1 |
| The same, only pairs alike in space | 20.2 | needs premise B1; does not fit the pair traces |
| One isolated pair with the model's bond law | 22.2 to 22.3 | its motion is 2 to 3 times too large; not used |
| Motion in proportion to strength | 26.3 | assumption |
| Production, `2 a_kin` | 23.4 | second half not derived |

So the model gives **16.9 MeV** inside the nucleus: 11.7 from the change of motion and 5.3 from the bonds and cells. The other 6.4 MeV of production's
coefficient has no source. Nothing was scored against data.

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

### An isolated pair: no

Like and unlike bonds are traces of the same braid word with different weights
(`_k2_slot1_balls` in `computations/tetrahedral_3d_simplicial_binding.py`), at one length `d`, with one radial law `−V₀ e^{−2r/λ̄_π}` (premise B1).
They differ in strength only. For one isolated pair the lowest state is known in closed form (Bessel functions). Its motion energy grows as
`strength^s`, with `s` = 0.52 to 0.53 at the model's pair energies, between 1/2 for a weak and 2/3 for a strong bond. Equal shares would need `s = 0`.
Production's value would need `s` = 0.655.

If unlike bonds hold `e` more motion than like bonds, the attraction behind them has `e` more dependence on `N − Z` (`unequal_share`). To first order,
the coefficient is `17.8 + 8.4 s`.

Preregistered in `computations/probes/bond_motion_share/`, before the run; G1 to G3 held. Not blind: the limits of `s` and the value that production
needs were known.

This rule is not used, because its size is wrong: six isolated pairs per nucleon would move with 42 to 71 MeV, and nucleons at this density with
21.0 MeV.

### Inside the nucleus: yes when `N = Z`

`a_kin` comes from filling levels. At `N = Z` the four kinds of nucleon fill the same levels, so every pair, like or unlike, has the same distribution
of momenta, and the motion of the filled levels is the same per pair. In the picture that gives `a_kin`, the equal share is therefore a consequence.

What changes with `N − Z` is how often nucleons sit next to each other, because two of the same kind and spin avoid each other, and this depends on
the fillings. Two calculations were preregistered. In both the total is fixed by the ruling and the weights, and nothing is fitted.

**Bonds and cells at the neighbour distance** (`PREREGISTRATION-3-cells.md`, `cells.py`). The binding model gives weight to neighbours at distance `d`,
to triangles that hold both kinds and to tetrahedra that hold two and two. MeV, coefficient of `x²`:

| | Fillings held | Fillings free |
|---|---|---|
| Pairs | 0.72 | 0.57 |
| Triangles | 4.17 | 4.01 |
| Tetrahedra | 1.27 | 1.40 |
| Motion held in the pairs | 0 | −0.72 |
| Change of motion `a_kin` | 11.68 | 11.68 |
| **Total** | **17.8** | **16.9** |

J1 to J3 held. The preregistration quotes `f(k_F d)²` = 0.019, which is the value of another form factor; the right one is 0.176, and the probe uses it.

**The bond law spread over all distances** (`PREREGISTRATION-2-medium.md`, `medium.py`). This uses premise B1, which was made for the stiffness of one
bond. It gives 15.9 MeV if bonds act on all pairs and 20.2 MeV if they act only on pairs alike in space. The second needs isospin 1 stronger than
isospin 0 by 1.65 to 1, the opposite order of the pair traces. H1, H2 and H3 all failed: they expected both values above 17.8 MeV, the second one
closer to it, and one of them at production's value.

The first calculation is the one reported, because it uses the model's counting and not premise B1. That was fixed before it was run.

### Limits

- First order: a strong attraction also distorts the filled levels, and that is left out.
- Octahedra are left out. Uniform matter only, so no surface part.
- Exclusion can also be booked as motion of pairs: `14ε_F/15` for like and `4ε_F/15` for unlike pairs. Then `a_kin` would be counted already and only
  6.2 MeV would remain. The ruling, which adds the change of motion to the bonds, excludes this reading.
- Free motion is assumed. Hopping between the sites gives 4.8 MeV instead of `a_kin` = 11.7.

## Earlier derivation of production's second half

`computations/probes/bulk_terms_site_geometry/RESULTS.md` §18 (arm L1) finds 13.0 MeV for that half from a contact force that acts equally on every
pair allowed to touch. It uses the same idea, `a_vol + 3ε_F/5` as the attraction, so it fits the ruling's bookkeeping. But it needs like
bonds half as strong as unlike bonds on average. The model's ratio is 0.788. So that derivation does not use the model's own bonds.

## What would change it

The next order, in which the attraction distorts the filled levels. It is stronger for unlike pairs, which can also meet with equal spins.

## Pairing (bean `qou-r6r0`)

If a bond energy is net, two neighbours attract more strongly than the bond energy, by the motion the bond holds: 3.50 MeV per pair. The neighbour
attraction with all cells rises from 5.23 to 8.74 MeV. The earlier calculations, repeated with it (`PREREGISTRATION-4-pairing.md`, `pairing.py`; K1 and
K2 held):

| | Bond energy as attraction | Motion added back | Production |
|---|---|---|---|
| `λ/2` at A = 208, protons, sharing a site free (MeV) | 0.306 | 0.50 | 0.706 |
| `λ/2` at A = 208, neutrons, sharing a site free (MeV) | 0.281 | 0.45 | 0.706 |
| Gap with sharing forbidden, pair alike in all directions (MeV) | 0 | 0 | |
| Gap with sharing forbidden, `T2g` (MeV) | 0.27 | 1.9 | |

So the net reading raises the strength to about two thirds of production's, as long as two nucleons may share a site. If they may not, the usual pair,
alike in all directions, still does not form. A pair with `T2g` symmetry does, but whether it gives the odd-even steps of a finite nucleus was not
calculated. The cost of sharing (319 and 410 MeV) was derived for bonds read as attractions, and is not settled for net bonds.

## Literature

The kinetic coefficient `ε_F/3` is the textbook Fermi-gas result (Bethe and Bacher 1936). The split of the symmetry energy into a kinetic and a
potential part was reviewed in the probe above, §16. No new source was used.
