# Preregistration 8: does a j-resolved pair capacity at the Fermi level carry the remaining pairing A-shape? (beans qou-r6r0, qou-jn4w)

Committed before `jshell_probe.py` exists or runs. Scope (a), diagnostic; Conditional on the class
`RadialSpinOrbitReductionHypothesis` (`QOU/MassTheory/FramingSpinOrbitDiracScale.lean`, no instance) for the level order.
Nothing wired, no Lean class, no measured value in any proof.

## Why (from preregistration 7 and the literature)
Preregistration 7 (Addendum 6) was negative; its labelled post hoc look left a peak of c at A ≈ 101–150. Bertsch et al. 2009
(arXiv 0812.0747) tie the gap to the single-particle level density at the Fermi surface and its 2j+1 degeneracy (quenching where a
j = 1/2 orbit sits at the Fermi level, N = 125). Racah seniority for a single j-shell gives the odd-even difference GΩ_j/2 with
Ω_j = (2j+1)/2 (Talmi, *Simple Models of Complex Nuclei*, ch. on seniority). The corpus capacity Ω_V1 counts the whole oscillator
shell (k+1)(k+2)/2, so it has no j-resolution.

## Construction (fixed now)
Single-particle levels: the corpus spherical Nilsson centroid `nilssonCentroidLevel C D N l aligned` =
N + 3/2 + D(l(l+1) − N(N+3)/2) + C·(l·s), l·s = l/2 (j = l + 1/2) or −(l+1)/2 (j = l − 1/2), with the class values
C = −(q−1), D = −(q−1)/4 at the pinned q (`qou_substrate.constants.q_at`). Levels for N ≤ 9 oscillator shells, filled in order of
energy (ties broken by smaller N, then smaller l, then j = l + 1/2 first), 2j+1 particles each, per species.
For an OES point at odd neutron number N (odd proton number Z), the Fermi orbit is the orbit that holds the N-th neutron
(Z-th proton), and c_i = Δ3_i / (ε·Ω(i)/(2A)), ε = 0.449 MeV, selection and bins as in `shellsmooth_probe.py`.

## Trials (three, fixed now)
- **J0** control: Ω = whole oscillator shell (k+1)(k+2)/2 of the species' own Fermi shell (C = D = 0), i.e. the step capacity per species.
- **J1** Ω = (2j+1)/2 of the Fermi orbit, levels with the class (C, D).
- **J2** Ω = (2j+1)/2 of the Fermi orbit, levels with C only (D = 0).

Statistics as in preregistration 7: spread of the 12 bin medians, mean level, heavy fall F (221–400 vs 101–150), rise R (101–150 vs 17–30).

## Predictions (fixed now)
- **P1** J1 spread < 25 %.
- **P2** J1 spread < J0 spread.
- **P3** J1 |F| < 15 %.
- **P4** (guard, level) the J1 mean level is reported; no prediction on it, since Ω_j is a different normalisation from Ω_V1 and the
  dim_q(27) level is not expected to survive.

## Reading
P1 and P3 hold: the pairing A-shape is carried by the j-degeneracy at the Fermi level, so the pairing term belongs with the shell term
and inherits its premises (the class (C, D)); a derivation then needs C and D (qou-jn4w), not a new pairing constant.
P2 fails: j-resolution makes the shape worse; record as a negative. No trial added after seeing results; extra looks are labelled post hoc.
