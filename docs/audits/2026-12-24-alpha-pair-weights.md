# α formation with the arm's own level energies: the pair weights do not come out

Date: 2026-12-24. Bean `qou-o6v0`. Follows `2026-12-24-alpha-formation-norm.md`. No scored value changes.

## Answer

The formation factor `S` is not derived. The spectrum the production arm already has, with its pairing
gap `(3/2) w_tet/√A`, gives values that are too small for all six emitters, by a factor 2 for ²¹⁰Po, about
20 for ²¹²Po and ²¹⁴Po, and up to 120 for ²³⁸U. No single gap size repairs this.

## Preregistered test

Rule and predictions: `computations/probes/alpha_formation_budget/PREREGISTRATION-levels.md`, committed
before the code. Not blind: the needed values were known. BCS occupations over the arm's 30 spherical
subshells, exact pair overlaps and norm from the earlier note, nothing adjusted.

| Nuclide | `S` | Needed | log₁₀ ratio | with twice the gap |
|---|---:|---:|---:|---:|
| ²¹⁰Po | 0.00385 | 0.0091 | −0.37 | +0.34 |
| ²¹²Po | 0.00611 | 0.118 | −1.29 | −0.81 |
| ²¹⁴Po | 0.00811 | 0.172 | −1.33 | −0.90 |
| ²²²Rn | 0.00648 | 0.235 | −1.56 | −0.90 |
| ²²⁶Ra | 0.00446 | 0.217 | −1.69 | −0.88 |
| ²³⁸U | 0.00229 | 0.280 | −2.09 | −1.08 |

| Prediction | Result |
|---|---|
| E1: ²¹⁰Po falls by more than 0.3 from its equal-level value | held (−1.26) |
| E2: ²¹²Po and ²¹⁴Po within 0.5 | **failed** |
| E3: `S(²¹²Po)/S(²¹⁰Po)` between 3 and 30 | **failed** (1.59; needed 13) |
| E4: all six within 1 | **failed** |

Twice the gap is shown because the arm itself uses both: `(3/2) w_tet/√A` in its α step and `3 w_tet/√A` in
its binding table (audit 2026-12-17, item SH4). No rule picks between them.

## Why it fails

* **The weights are too concentrated.** With a gap of 0.35 MeV against splittings of 1.5 and 1.8 MeV,
  almost the whole pair sits in 2f7/2 and 2g9/2. The size of `S` comes from many orbits adding up.
* **²¹²Po leaves no room.** Two pairs with no correlation between protons and neutrons can reach at
  most 23/143 = 0.161 at 22 quanta, for any weights (`formation_le`, `alpha_pairs_share`). The needed
  0.118 is 73 % of that limit; equal energies give 37 % and this spectrum 4 %.
* **One gap cannot serve both.** In an exploratory scan (not preregistered) the ratio of ²¹²Po to
  ²¹⁰Po falls from 4.0 at half the gap to 0.9 at twice the gap and stays below 1 up to eight times. The
  needed ratio is 13. The ratio is highest where both values are far too small.

This points to the correlation between the proton pair and the neutron pair, which the closed shell at
N = 126 would suppress in ²¹⁰Po and allow in ²¹²Po. That is an inference from the limits above, not a
derivation.

## What is missing, exactly

1. **The proton-neutron interaction in the open shells.** No operator for it, and no strength, is in the
   repository for protons in shell 5 and neutrons in shell 6. It is now the first item: it is the only
   listed part that can raise ²¹²Po past 0.161 without also raising ²¹⁰Po.
2. **The pairing strength.** `(3/2) w_tet/√A` and `3 w_tet/√A` are both readings.
3. **Projection to a fixed particle number.** BCS mixes numbers, and at a large gap `S` passes the limit
   of a single pair (0.247 against 0.161 at six times the gap), so large-gap values are not trustworthy.
4. **Partly filled daughter shells and deformation,** which matter from ²²²Rn upward. Left out here.

## Limits of this calculation

The needed values assume a flat interior and rest on PR #18378, which is not merged. For ²¹⁰Po the
neutrons leave a filled shell with 20 or 22 quanta; the single-pair normalisation is used there too.

## Literature

The BCS overlap of pairs with an α, and the finding that pairing alone falls short while proton-neutron
correlation adds to it, are established topics (Mang; Delion; Lovas, Liotta, Insolia, Varga, Delion
1998). Cited from memory and not re-read, so no number is taken from them and no novelty is claimed.
