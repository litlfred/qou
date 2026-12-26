# One neutral particle is independent of the other charge conditions

Lean: `QOU/StandardModel/NeutralParticleIndependence.lean`. Bean `qou-v42n`. Analysis only: no
paper text, scored value or scorecard row changes, and no measured value enters.

## Question

The charges of one generation follow from the generating object `5 = W ⊕ V` once one particle is
known to be neutral. Does any block of the paper force that particle? If not, is it independent of
the other conditions?

## Literature first

- Geng–Marshak 1989 and Minahan–Ramond–Warner 1990 (both in `references.bib`): anomaly freedom
  fixes the hypercharges of one generation up to an overall scale; a further input fixes the scale.
- Tong, *Line operators in the Standard Model* (arXiv:1705.01853): the `ℤ/6` that acts trivially
  on the matter fields, and the global form of the gauge group.

In the corpus: `HyperchargeScaleNotAnomalyFixed`, `NeutralVLineSearch`,
`NeutralLineWindingCentreBlind`, `NeutralLineNotHecke`, `NeutralLineRibbonTwist`, `NeutralVLineCoev`
and `2026-12-14-neutral-line-three-attacks.md` treat the conditions one at a time. No joint statement
was found.

## Candidates in the paper

| Candidate | What it does |
|---|---|
| Named choice N12: a non-zero Higgs doublet vacuum in `V` with an unbroken charge | gives a neutral line; it is a choice, and it is equivalent to the missing input |
| `prop:neutral-lepton-fixes-charges` | assumes one neutral lepton, and says so |
| `Q = T₃ + B/2`, `B = 1/3` per quark (up-quark, flavour-charge and Coulomb-charge blocks) | writes the coefficient `1/2`; that coefficient is equivalent to a neutral nucleon |
| Anomaly equations, volume forms, integral colour singlets, fractional colour | hold at every faithful winding |
| Level-one `ℤ/6` glue (`prop:hypercharge-glue-witt-class`) | holds at every winding `±1` mod 6, so it fixes `Y_Q` only modulo 1 |
| Electron charge `∓1` (N37) | given fractional colour, equivalent to a neutral particle; N37 obtains it from the neutral lepton |
| Mass pairing of the charged singlet with a doublet lepton | equivalent; every route to it uses N12 |
| Coevaluation `𝟙 → V ⊗ V*`, trivial electromagnetic twist on a `V` strand | the first is neutral for every charge; the second restates the input (`NeutralVLineCoev`, `NeutralLineRibbonTwist`) |
| Right-handed neutrino `Λ⁰` | neutral at every winding, so it decides nothing |

## What is proved

Six times the charges are integers: `w` on each line of `W`, and `a`, `b` on the lines of `V`. The
listed conditions are `a - b = 6`, `3w + a + b = 0`, `6 ∣ a`, `6 ∣ b` and `6 ∤ w`.

1. `listed_iff`: the solutions are exactly `w = 2n`, `a = 3 - 3n`, `b = -3 - 3n`, for `n` odd and
   prime to 3. This is the complete list.
2. `listed_consequences`: every solution also has vanishing linear, cubic and mixed anomaly sums,
   an isotropic level-one glue, charge conservation in beta decay, and a neutral atom made of `uud`
   and the charged lepton.
3. `neutral_forms`: on a solution these are one statement: a neutral line of `V`, a neutral
   nucleon, a neutral doublet lepton, a Higgs doublet vacuum fixed by the charge, the charged
   singlet being conjugate to a doublet lepton, and a doublet lepton of unit charge.
4. `listed_at`: that statement holds exactly at `n = 1` and `n = -1`, which are charge conjugates.
5. `neutral_particle_independent`, `infinitely_many_without`: it is neither provable nor refutable
   from the listed conditions. Every winding `6k + 5` is a solution without a neutral particle.

The first one is `n = 5`. In the sign convention of the paper (`n = -5`) the charges are

| u | d | uud | udd | ν | e |
|---|---|---|---|---|---|
| 4/3 | 1/3 | 3 | 2 | -2 | -3 |

It passes every listed condition, and its hydrogen atom is neutral.

## Scope

Independence is from the conditions listed here, not from every sentence of the paper. It is a
statement about the charge assignment, not a model of the whole framework.

"The least faithful winding" also selects `n = ±1` (`neutral_iff_least`). The corpus has no
condition that asks for the least one, and this note does not propose one.

## For the owner: one sentence of the paper

The consequence in `hypercharge-glue-witt-class.md` says that the glue "recovers the scale
`Y_Q = ±1/6`" from a different input than the neutral lepton. The glue label lives in `ℤ/30`, so it
gives `Y_Q ≡ ±1/6` modulo 1, and `n = 5` with `|Y_Q| = 5/6` also passes. The proposition is
correct on `ℤ/30`; the sentence reads as if the scale were fixed. The text is not changed here.
