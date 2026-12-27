# More sites than nucleons: preregistration (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Diagnostic only: nothing wired, no parameter chosen, no measured nuclear energy used. It follows
`2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`: with one nucleon per site nothing can move, so the kinetic energy and the pairing vanish.

## Where a finer spacing can come from

The site spacing in use, `d = 3λ̄_π/2`, is the mean separation of the pair density. `SpacingRatioFree.lean` shows that the density does not fix the
functional: its mode gives `d_s = λ̄_π = 1.414 fm` under the same premises (`SpacingIsPairDensityMode`, no instance). That is the only finer spacing
named in the repository. It is a second reading, not a derivation. It gives `ν = (3/2)³ = 27/8` sites per nucleon. Ratios `d/d_s` of
1, √2, 2 and 3 are computed too, only to show the trend.

The nucleon density is held at one per `d³/√2`, that is `r₀ = 1.172 fm`. This is then an input, no longer the packing of the sites.

## What is on paper before any run

- Bonds join nucleons at distance `d`. The distances on the finer sites are `√n · d_s`, and `9/4` is not a whole number. So at the
  mode spacing no two sites are `d` apart, and the bonds would have to join nearest finer sites.
- The packed state of the finer sites then keeps every bond, at a density `27/8` times higher: `r₀ = 0.781 fm`. So if bonds decide, a finer
  spacing contradicts `r₀ = 1.172 fm`.
- The hop fixes a constant: a nucleon at rest has energy 0 only if each site carries `+12 t`. The earlier table left that out.

## Calculation

1. `T(λ)`, `λ = d/d_s`: least energy of motion per nucleon at the fixed density, four kinds, `t_s = λ² t`, measured from a nucleon at rest.
   Compare with the whole bond energy of the bulk, 15.379 MeV per nucleon.
2. Coefficient of `x²` (`x = (N − Z)/A`, from 0 and 0.2): motion on the lattice, plus sharing a site with the full two-body
   scattering on the lattice, `T_U = U/(1 + U W/(24 t_s))`, `W = 1.34466` (the face-centred cubic Watson value, checked numerically), plus the average bond coefficient
   divided by `ν`. `U` = 319 and 410 MeV for the two channels.
3. Gap of a pair with spin 0 and isospin 1 that never shares a site, in `A1g`, `Eg`, `T2g`, at `λ = 3/2`, with the cell attraction at the lower
   occupation `1/ν` of the surroundings.

## Predictions

- **F1** `T(λ)` exceeds 15.379 MeV for every `λ` in the list, so no state in which nucleons move is bound by the bonds.
- **F2** The coefficient at `λ = 3/2` is below 23.1 MeV, the value of the scored recipe.
- **F3** No gap above 0.01 MeV at `λ = 3/2` in any of the three symmetries.

Hand estimates existed: about 16 MeV for `T(1)` from the earlier run, 23.7 MeV for the continuum, and a coefficient near 14 MeV. So F1 and F2 are not blind.
