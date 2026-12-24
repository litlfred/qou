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
  most of the open-shell occupation sits in 2f7/2 and 2g9/2. The size of `S` comes from many orbits adding up.
* **²¹²Po leaves little room inside these shells.** Two pairs with no correlation between protons and neutrons can reach at
  most 23/143 = 0.161 at 22 quanta, for any weights (`formation_le`, `alpha_pairs_share`). The needed
  0.118 is 73 % of that limit; equal energies give 37 % and this spectrum 4 %.
* **One gap cannot serve both.** In an exploratory scan (not preregistered) the ratio of ²¹²Po to
  ²¹⁰Po falls from 4.0 at half the gap to 0.9 at twice the gap and stays below 1 up to eight times. The
  needed ratio is 13. The ratio is highest where both values are far too small.

So a constant gap on this spectrum, inside shells 5 and 6, is the wrong rule. The table alone does not say
which missing part is responsible.

## What the literature says about it

Read through a machine summary of the two papers, not line by line.

* arXiv:1004.4523 finds the same contrast from data: the formation probability of ²¹²Po is 10.7 times
  that of ²¹⁰Po at 9 fm. It explains it by pairing over **high-lying orbits**, which neutron particles
  (²¹²Po) reach more easily than neutron holes (²¹⁰Po). It argues that the proton-neutron interaction
  matters little in these two nuclei, because their low orbits differ.
* arXiv:1208.1422 also calls that interaction minor for ²¹²Po. Its `S` for ²¹²Po rises from 0.00032 in
  a small space to 0.011 in a large one, and 0.011 gives nearly the measured width with their well.

Two consequences. The proton-neutron correlation is not the first suspect. And their `S` = 0.011 is ten
times below the 0.118 "needed" here with a flat interior, while ours is 0.006. So a large part of the
shortfall at ²¹²Po may be in the interior speed and not in `S`. The two definitions of `S` have not
been shown to match, so this is a lead, not a result.

## What is missing, exactly

1. **A pairing operator that depends on the orbits.** The gap here is one constant. Published work uses a
   force that couples the low orbits to many others, including unbound ones, and gains from the
   surface. I found no such operator in the repository. More shells alone do not help (next section).
2. **The interior speed of the α.** The needed `S` assumes a flat well. A real well changes it.
3. **The pairing strength.** `(3/2) w_tet/√A` and `3 w_tet/√A` are both readings.
4. **Projection to a fixed particle number.** BCS mixes numbers, and at a large gap `S` passes the limit
   of a single pair (0.247 against 0.161 at six times the gap), so large-gap values are not trustworthy.
5. **Partly filled daughter shells and deformation,** which matter from ²²²Rn upward. Left out here.
6. **Proton-neutron interaction between shells 5 and 6.** The repository has an odd-odd pairing term
   `6 w_tet/A`, but I found no operator between these shells. Minor for Po according to the papers above.

## Higher shells with the same gap add nothing

Preregistered in `PREREGISTRATION-high-orbits.md`; all three predictions held. Shells up to 12 are
included, shell pairs with equal quanta add as amplitudes with the most favourable signs, and each count
of quanta is divided by its proved weight.

| Highest shell | 6 | 7 | 8 | 10 | 12 |
|---|---:|---:|---:|---:|---:|
| `S(²¹²Po)` | 0.00535 | 0.00505 | 0.00501 | 0.00498 | 0.00496 |
| `S(²¹⁴Po)` | 0.00728 | 0.00714 | 0.00712 | 0.00710 | 0.00708 |

With shells up to 12, 99 % of the value sits at the lowest allowed count, 22 quanta. The orbit energies
above the arm's 30 subshells are an extrapolation of its formula.

## Limits of this calculation

The needed values assume a flat interior and rest on PR #18378, which is not merged. For ²¹⁰Po the
neutrons leave a filled shell with 20 or 22 quanta; the single-pair normalisation is used there too.

## Sources

* [arXiv:1004.4523](https://arxiv.org/abs/1004.4523), α decay systematics and pairing modes.
* [arXiv:1208.1422](https://arxiv.org/abs/1208.1422), α decay in the complex-energy shell model.

No novelty is claimed.
