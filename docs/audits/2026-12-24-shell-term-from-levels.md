# The shell term and the proton-neutron coupling from the scored calculation's levels

**Date:** 2026-12-24. Beans `qou-jn4w`, `qou-dn2m`; issue #18338. **Nothing is wired and no predicted value changes.**
Probe with preregistration: `computations/probes/shell_term_from_levels/`. Lean:
`QOU/MassTheory/BandShellLaw.lean`, over any commutative ring, no `sorry`.

**Corrected 2026-12-26.** Three statements were wrong. (1) The levels are those of the scored calculation, not a
consequence of the postulates, so shell closures are not derived here. (2) The numbers use Strutinsky smoothing, which the
ruling of 2026-12-15 does not admit into a derivation unless the model gives it; they are a diagnosis only. (3) The shell
term is not to be added to the bond energies: by the ruling of 2026-12-24 those already include the motion of the nucleons.

## Result

The scored arm takes from outside: the list of magic numbers, an amplitude for each, a skew of 4, and a
rule for deformation. The arm also contains a level scheme (used only for pairing), which is itself assumed: nucleons
in an oscillator, with the orbital and spin-orbit strengths as conditional readings (named choice N43). The probe puts
the shell sum of that scheme, with protons and neutrons sharing one oscillator of fixed volume, in place of the four.
This adds no fitted constant, but it derives none of them.

The shell energy is the level sum minus its Strutinsky-smoothed value. The model does not supply that smoothing.

| Shell and deformation terms | Binding | Q_alpha | Q_beta | Binding rms, smooth terms refitted | Q_alpha, refitted | Q_beta, refitted |
|---|---|---|---|---|---|---|
| Hand table and deformation rule (production) | 0.545 % | 17.4 % | 11.9 % | 2.13 MeV | 13.3 % | 14.7 % |
| From the arm's levels, protons and neutrons coupled | 0.614 % | 21.6 % | 15.1 % | 2.10 MeV | 12.3 % | 13.2 % |
| The same without the coupling | 0.637 % | 36.5 % | 18.5 % | 4.87 MeV | 37.0 % | 17.0 % |

Medians over 2477 bulk nuclei. The refit is a diagnosis: it gives every row the same eight smooth terms, so what is
compared is the shell part. It is not a proposal for values. Q_beta here is the difference of bindings.

- With the smooth terms put aside, the term from the arm's levels does as well as the hand one. In the rms it is a little worse on
  Q_alpha (1.04 against 0.83 MeV) and better on Q_beta (1.01 against 1.14 MeV).
- As the arm stands, putting it in makes all three printed errors larger. The hand table was hiding part of
  the error of the smooth terms (ranks 1 to 3 of the evaluation).
- It should not be wired, alone or with the smooth terms. The bond energies are net and already include the nucleons'
  motion, so adding a sum of single-nucleon levels would count that motion twice.
- The coupling is not a correction. Without it the binding rms more than doubles.

## What is proved

For levels spread evenly over bands of capacity Ω, spacing ω, gap g between bands, filled fraction f:

- **Shape and amplitude** (`band_law`): shell energy = (Ω g / 2) f (1 - f), exactly. The tabulated 1 - 6 f (1 - f) is
  this shape with amplitude Ω g / 12, moved by a constant (`tabulated_shape_sum`).
- **Offset** (`zero_at_closure`): the energy is zero at a closure. The constant 1 in the tabulated shape is a smooth
  term and belongs with the smooth energy.
- **Skew** (`growing_law`, `skew_eq_four_growth`): if capacity grows by the fraction r per shell at constant spacing,
  the skew is 4 r to first order. A skew of 4 would need shells that double. The ladder has r between 0.3 and 0.4
  above 28, so between 1.2 and 1.6.
- **Coupling** (`quanta_product`, `shared_volume_cross`, `closed_shell_quadrupole`): at fixed volume the oscillator
  energy is 3 (Λx Λy Λz)^(1/3) ω. To second order it falls by q²/(4Λ), with q the quadrupole quanta and Λ all quanta. With
  q = q_p + q_n the cross term is q_p q_n/(2Λ): the strength is fixed. A full shell has q = 0. The Lean covers the
  product, the cross term and the vanishing; the expansion of the cube root is done by hand.

## Predictions against outcomes

| | Predicted | Found |
|---|---|---|
| P1 band law within 30 % at 28, 50, 82, 126 | yes | **no**: 0.45, 1.01, 1.70, 1.50 against 0.03, 0.54, 1.08, 1.14 ħω. The offset was wrong; now a theorem |
| P2 hand amplitudes too small at 28, 50, 82 | yes | **no at 28**: hand 0.26, levels 0.03. Yes at 50 (0.52, 0.54) and 82 (0.92, 1.08) |
| P3 skew below 4 on every band | yes | **no**: 8.2 on 28-50 and 5.2 on 126-184, where a subshell sits inside the band; near 0 on 50-82 and 82-126 |
| P4 binding worse as is; refitted rms within 10 % | yes | **no**: 0.538 %, slightly better; refitted 27 % worse (old deformation rule kept) |
| P5 cross term lowers the refitted rms | yes | **mixed**: 2.71 to 2.42 MeV with the levels, 2.13 to 2.31 with the hand table, which counts it twice |
| L4 corrected law within 30 % at 82 | yes | yes, 1 %. Elsewhere 0.59 to 1.14 of the law, and 0.20 at 28 |
| PN2 oscillator without mixing beats the rule | yes | **no**: 4.78 MeV |
| PN3 with mixing beats the levels under the old rule (2.71) | yes | yes, 2.10 MeV |

PN2 and PN3 were each written down after the earlier runs had been seen. PN3 adds the mixing of l and l ± 2 that the
field forces; it was not chosen among alternatives. Smoothing widths of 1.0 to 1.5 move the 2.10 by at most
0.09 MeV, and a coarser field grid does not matter.

## What is still missing

1. **The two level parameters.** The spin-orbit strength C_K and the l² strength D_Thomas are conditional
   readings. `docs/audits/2026-12-23-total-spin-shell-no-go.md` proves that the present premises do not fix them.
2. **28 and 184.** The levels give almost no shell binding at 28 and none at 184. The hand table puts both in. The
   levels have weak closures at 40 and 170 instead. The largest refitted errors are below A = 60 and above 200 (2.8 and 3.1 MeV).
3. **The rest of the one-body part.** A free function of Z plus one of N still lowers the rms from 2.10 to 0.57 MeV.
   That gap sits in the level scheme, not in the coupling.
4. **The cost of deforming the surface and the charge.** Only the oscillator's own cost is counted.
5. **The smooth terms**, ranks 1 to 3 of the evaluation.
6. **The levels themselves.** They need the spectrum of a one-nucleon operator derived from the postulates.

## Literature

- The shell-correction method is standard; a review of its limits is
  [Remarks on the nuclear shell-correction method](https://link.springer.com/content/pdf/10.1140/epja/i2016-16144-8.pdf).
- That a volume constraint on the oscillator acts as a many-body force of fixed strength is known:
  [Constant-volume constraint and many-body forces in the Nilsson model](https://www.osti.gov/biblio/6583623) and
  [Volume conservation in the Nilsson model](https://www.osti.gov/biblio/5651907).
- That deformation is driven by protons and neutrons together is known:
  [Nuclear deformation: a proton-neutron effect](https://www.osti.gov/biblio/5158121).
- These were found by search and seen as titles only, not read.
- In the corpus, stages 2 and 3 of `qou-dn2m` ran a deformed shell sum. It was better for Q_alpha at A = 180 to 209 and
  worse over the full range. They were scored without refitting the smooth terms.
