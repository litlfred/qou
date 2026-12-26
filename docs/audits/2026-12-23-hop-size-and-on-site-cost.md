# The hop, the cost of two nucleons on one site, and why nucleons do not spread (2026-12-23)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Follows `2026-12-23-packed-network-asymmetry-pairing.md`.
Owner card tap 13:57:41Z, *"Yes, derive both quantities"*. Nothing is wired and no computed value changes.

## Result

1. **Hop.** On the face-centred cubic sites with spacing `d`, `t = ħ²/(4 m d²)`. It is the only
   nearest-neighbour hop whose long-wave limit is the free kinetic energy `ħ²k²/2m`.
2. **Cost of two nucleons on one site.** `U = (7/6) δ` for a spin-1 isospin-0 pair and `(3/2) δ` for a spin-0 isospin-1
   pair, with `δ` the Δ–nucleon mass difference. For three or four nucleons the cost is exactly the sum over pairs.
3. **Consequence.** `U` is more than a hundred times `t`, so nucleons stay one per site. The total hopping energy is
   at most `288 t²/U` per nucleon, and so is the asymmetry it can produce. The missing asymmetry does not
   come from this route at one site per nucleon.

## Premises

| | Premise | Status |
|---|---|---|
| H1 | Nucleons hop between nearest FCC sites, free at long wavelength | premise |
| H2 | One site per nucleon, spacing `d = 3λ̄_π/2` | a reading, not derived (`2026-12-19-spacing-principles.md`) |
| H3 | The only cost of sharing a site is the colour-spin contact energy of `3A` quarks in one orbital, at the strength that splits Δ from N | premise |
| H4 | `m_Δ/m_p = [5]/[2]²` | corpus reading, used only for the numbers below |

`t` and `U` are derived from H1 to H3. They are not derived from the network alone.

## Derivation

**Hop.** `Σ_δ (k·δ)² = 4d²|k|²` over the twelve neighbours, so `t Σ_δ (1 − cos k·δ) = 2td²k² + O(k⁴)`.

**Cost.** The colour-spin eigenvalue `n(n−5) − 2κ + (4/3)S(S+1) + 4T(T+1)` is already in
`TwelveQuarkWignerPauliBinding.lean`: −8 for N, +8 for Δ, 8/3 and 8 for the two six-quark pairs. So the pair costs are
`56/3` and `24` in units where `δ = 16`. New here: with `2(S(S+1) + T(T+1)) = A(4−A)`, which holds on the antisymmetric
spin-isospin states, the cost for `A` nucleons is `56/3` per (1,0) pair plus `24` per (0,1) pair.

**Exchange.** For two sites the lower root of `E(E − U) = 4t²` is about `−4t²/U`. So the two exchange strengths are in
the ratio 9 : 7, favouring the isospin-0 pair.

**Bound (on paper; its counting and square steps are in Lean).** Take as many nucleons as sites, and `U` the smaller
pair cost.
- Empty sites are at most as many as pairs sharing a site. So the cost is at least `U/2` per empty site plus `U/2` per
  pair sharing a site.
- Split each site's share over its 12 bonds. On a bond holding `n` nucleons the hopping has norm at most `t·min(n, 8−n)`.
- For `n = 2` the block is `0` on the singly occupied state, `U/12` on the doubly occupied one, coupled by `2t`. Its
  lowest value is at least `−48t²/U`.
- For every other `n` the share exceeds the hopping when `U ≥ 72t`.
- Six bonds per site give `E ≥ −288 t²/U` per nucleon. Any `N, Z` has a packed state with zero hopping and sharing
  energy, so `E ≤ 0`. Hence two values of `N − Z` at the same `A` differ by at most `288 t²/U` per nucleon.

## Size (comparison only, in no proof)

Hand arithmetic, not a preregistered probe. I estimated `t/U` before writing this down, so it is not blind.
Inputs: H2, H4, `m_π`, `m_N`.

| Quantity | Value |
|---|---|
| `t` | 2.31 MeV |
| `δ` (H4) | 273 MeV |
| `U`, the two channels | 319 and 410 MeV |
| `U/t`, smaller channel | 138 (the bound needs 72) |
| Second-order estimate `24 t²/U` per nucleon, at most | 0.40 MeV |
| Ceiling, proved on paper, `288 t²/U` per nucleon | 4.8 MeV |
| Missing asymmetry coefficient (bean `qou-o16c`) | 8.3 MeV per `(N−Z)²/A` |

At `|N−Z| = A` the ceiling is below what is missing, and the second-order estimate is about twenty times below.

## What this does and does not exclude

- Excluded, under H1 to H3: the missing asymmetry coming from hopping at one site per nucleon.
- Not excluded: more sites than nucleons. Empty sites then exist at no cost and nucleons move through them. That needs
  a site spacing that is not the nucleon spacing, so it changes H2.
- H3 is the weak premise. Resonating-group calculations find the colour-magnetic repulsion real but too weak
  above about 300 MeV, and a flavour-spin force gives a stronger one (nucl-th/9906008). A stronger repulsion makes
  the ceiling lower. A cost below `72t`, about 166 MeV, would void the bound.
- Tension: `2026-12-05-bond-stiffness-at-d.md` finds a zero-point spread of about 0.8 λ̄ at this spacing, from a
  formal bond curvature. That is not small against `d = 1.5 λ̄`, while the result here says nucleons rarely share a site.
  The two use different premises and have not been reconciled.
- The bonds between nucleons on different sites are left out. The bound is on the model with hopping and sharing cost
  only; any `N − Z` dependence of the bonds is a separate question.

## Lean

`QOU/Nuclear/OnSiteCostAndHop.lean` (no `sorry`, any commutative ring except the last item):
`fcc_second_moment`, `hop_of_free_kinetic`, `free_kinetic_of_hop`, `core3_one`, `core3_two`, `core3_pairwise`,
`core3_three_four`, `two_site_secular`, `card_empty_le_pairs`, `exchange_block_nonneg` (ordered ring).
Not in Lean: the operator norm on a bond, the assembly of the bound, and that the Casimir relation holds on the
antisymmetric states.

## Literature

- Bartz and Stancu, nucl-th/9906008 (read): colour-magnetic against flavour-spin repulsion; harmonic colour-electric
  confinement drops out of the two-nucleon problem.
- SU(4) Hubbard model at one particle per site: 2107.11219, 2403.04319 (abstracts read). No critical `U/t` was found
  for the face-centred cubic lattice, so the bound above does not rely on one.
