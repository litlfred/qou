# More sites than nucleons: does a finer spacing let nucleons move and stay bound? (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Follows `2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`. Diagnostic: nothing is wired, no
predicted value changes, no parameter is chosen, and no measured nuclear energy is used. Preregistration, committed first, and probe:
`computations/probes/finer_spacing/`. F1 to F3 held; F1 and F2 were not blind.

## Result

1. **No spacing tried binds moving nucleons.** At the density of `r₀ = 1.172 fm`, motion costs at least 16.0 MeV per nucleon with one site per
   nucleon and 18.6 to 20.4 MeV on finer sites. All bonds of the bulk together give 15.4 MeV. So motion alone outweighs every bond.
2. **The symmetry energy does not recover.** Its bulk coefficient is 7.4 MeV at the one finer spacing that the repository names, against 23.1 in the
   recipe that scored well.
3. **Pairing does not survive there.** No pair symmetry keeps a gap, because the surroundings are thinner and the hop is larger.
4. **A finer spacing does not keep 1.172 fm by itself.** If bonds join nearest sites, the nucleus packs at `r₀ = 0.781 fm`.

## Where the spacing comes from

The spacing in use, `d = 3λ̄_π/2`, is the mean separation of the pair density. Its mode gives `λ̄_π = 1.414 fm` from the same premises, and
`SpacingRatioFree.lean` proves that these do not decide between them. The mode is the only finer spacing named in the repository. It is a
reading, like the mean. It gives 27/8 sites per nucleon. The other ratios below only show the trend.

On the mode sites the possible distances are `√n · λ̄_π`, and `d` would need `n = 9/4`. So no two sites are `d` apart, and bonds of length `d`
have no place. Bonds between nearest sites fill all sites, which raises the density 27/8 times.

## Numbers

Nucleon density fixed at one per `d³/√2`. MeV per nucleon; coefficients are for `x²`, `x = (N − Z)/A`, from `x` = 0 and 0.2.

| `d` / site spacing | Sites per nucleon | Motion | Motion minus all bonds | Sharing a site | Coefficient: motion | sharing | bonds | total |
|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 16.0 | +0.7 | 13.9 | 4.8 | −4.5 | 6.2 | 6.5 |
| √2 | 2.8 | 18.4 | +3.0 | 8.9 | 7.8 | −2.8 | 2.2 | 7.2 |
| **3/2 (mode)** | **3.4** | **18.6** | **+3.3** | **8.2** | **8.2** | **−2.6** | **1.8** | **7.4** |
| 2 | 8 | 19.6 | +4.3 | 5.3 | 9.6 | −1.6 | 0.8 | 8.8 |
| 3 | 27 | 20.4 | +5.0 | 2.5 | 10.7 | −0.7 | 0.2 | 10.2 |

- *Motion* is the least energy of four kinds of nucleon on the lattice, measured from a nucleon at rest.
- *Sharing* uses the full scattering of two nucleons on the lattice, so an infinite cost stays finite. It is first order in the density, which is
  rough in the first row. It lowers the symmetry energy, because two neutrons of the same spin never share a site anyway.
- *Bonds* is the average over placements at the thinner occupation, pairs only.
- In column 4 all bonds are counted in full, which no state with moving nucleons reaches. That the bulk value is the largest bond energy per nucleon
  is assumed, not proved: small clusters have fewer neighbours to share their ports with.

## What this says about the model

The bond weights add up to about the net energy of nuclear matter. There is no room in them for the energy of motion. So one of two things holds:

- **The bond energies are net:** they already contain the motion. Then a kinetic symmetry term `a_kin D²/A` on top of them needs its own
  justification, and so does any level filling.
- **The bond energies are attractions only:** then an attraction of at least 16 to 21 MeV per nucleon, plus the net binding, is missing from the model.

The alpha-decay work found the same shortage on its own: its well needs 184 to 191 MeV for four nucleons, against 109 MeV from the neighbour bonds
(pull request 18682).

**Owner's ruling (2026-12-24, 07:09:53Z): the bond energies are net.** It is a working conjecture, not a derivation. Only the change of the motion
energy with `N − Z` may be added to the bonds, and it still has to be derived. Production already takes its bonds as net and adds `2 a_kin`; that
coefficient is not derived here.

## Limits

Uniform matter only. Forces of longer range than a cell are not in the model and were not tried. `U` (319 and 410 MeV) rests on the premises of
`2026-12-23-hop-size-and-on-site-cost.md`. Double precision.

## Literature and corpus

`2026-12-19-spacing-principles.md` (what fixes the spacing), `2026-12-07-one-density-one-length.md` (`r₀` from the spacing),
`2026-12-05-bond-stiffness-at-d.md` (a rigid site is not consistent with the zero-point spread, the same tension from another side). The lattice
sum is the known Watson integral of the face-centred cubic lattice, 1.3447; the grid gives 1.3403. No new source was used.
