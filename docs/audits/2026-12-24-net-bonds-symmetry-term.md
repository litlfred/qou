# The symmetry term when the bond energies already include motion (2026-12-24)

Bean `qou-o16c`; issue #18350. Follows `2026-12-24-finer-spacing.md`. Premise: the owner's ruling of 2026-12-24, 07:09:53Z, that the nuclear bond
energies are net. It is a working conjecture. Nothing is run against data, nothing is wired, no parameter is chosen.

## Result

The coefficient of `(N − Z)²/A` in uniform matter depends on how much motion each bond holds.

| Picture | Coefficient (MeV) | Status |
|---|---|---|
| Inside the nucleus, every pair holds the same motion, effective attraction fixed | 17.8 | equal share follows at `N = Z`; fixed attraction is an approximation |
| **The same, attraction adjusts, bonds act only on pairs alike in space** | **20.2** | **first order; premises below** |
| **The same, bonds act on all pairs** | **15.9** | **first order; premises below** |
| One isolated pair with the model's bond law | 22.2 to 22.3 | its motion is 2 to 3 times too large; not used |
| Motion in proportion to strength | 26.3 | assumption |
| Production, `2 a_kin` | 23.4 | second half not derived |

So inside the nucleus the bond law gives 15.9 to 20.2 MeV, and at least 3.2 MeV of production's coefficient has no source. Nothing was scored against
data.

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

### Inside the nucleus: yes at `N = Z`

`a_kin` comes from filling levels. At `N = Z` the four kinds of nucleon fill the same levels, so every pair, like or unlike, has the same distribution
of momenta, and the motion of the filled levels is the same per pair. In the picture that gives `a_kin`, the equal share is therefore a consequence.

What changes with `N − Z` is the effective attraction itself, because the fillings change and the bond law has a range. This was calculated to first
order (`PREREGISTRATION-2-medium.md`, `medium.py`). The total attraction is fixed at `15.4 + 21.0` MeV per nucleon and the split into like and unlike
pairs by the bond part 6.16 MeV, so nothing is fitted. The model does not say whether a bond also acts on pairs that are odd in space, so both cases
were run.

**All three predictions failed.** H1 expected both cases above 17.8 MeV, and one is below. H2 expected 20.2 to be the closer one, and it is not. H3
expected one case to reach production's 23.4 MeV, and none does.

### Limits

- First order in the bond law. A strong attraction also distorts the filled levels; that is left out.
- Triangles, tetrahedra and octahedra supply most of the 6.16 MeV. They are treated here as part of the pair strengths.
- With bonds on pairs alike in space only, the strengths needed are 1.65 to 1 for isospin 1 against isospin 0. The pair traces alone give 0.735 to 1
  (`2026-12-13-deuteron-unlike-share-from-spin-isospin.md`). So the cells must carry the difference, or this case does not fit the model.
- Exclusion can also be booked as motion of pairs: `14ε_F/15` for like and `4ε_F/15` for unlike pairs. Then `a_kin` would be counted already and only
  6.2 MeV would remain. The ruling, which adds the change of motion to the bonds, excludes this reading.
- Free motion is assumed. Hopping between the sites gives 4.8 MeV instead of `a_kin` = 11.7.

## Earlier derivation of production's second half

`computations/probes/bulk_terms_site_geometry/RESULTS.md` §18 (arm L1) finds 13.0 MeV for that half from a contact force that acts equally on every
pair allowed to touch. It uses the same idea, `a_vol + 3ε_F/5` as the attraction, so it fits the ruling's bookkeeping. But it needs like
bonds half as strong as unlike bonds on average. The model's ratio is 0.788. So that derivation does not use the model's own bonds.

## What would narrow it

Whether a bond acts on two nucleons that are odd in space. That decides between 15.9 and 20.2 MeV. It is a question about the pair bond's braid word,
not about a nucleus.

## Literature

The kinetic coefficient `ε_F/3` is the textbook Fermi-gas result (Bethe and Bacher 1936). The split of the symmetry energy into a kinetic and a
potential part was reviewed in the probe above, §16. No new source was used.
