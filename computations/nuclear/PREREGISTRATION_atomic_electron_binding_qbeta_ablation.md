# Preregistration: atomic electron binding in the production β⁻ Q (ablation)

Written 2026-12-29 before the probe first ran. Accuracy-map target 3
(`/mnt/project-files/accuracy-map-2026-12-29/accuracy-map.md` §4): "add the
atomic electron-binding term to heavy-nucleus β Q".

## Finding before the run (read from source, not measured)

The production producer
`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`
already adds the term. `delta_be_qbeta_tfsd_mev(Z) = B_el(Z+1) − B_el(Z)`
enters every composite Q_β⁻ (two-mass, line ~1138; canonical, line ~1212),
with `B_el` the Thomas–Fermi + Scott + Dirac–Schwinger (TFSD) total
electron binding on the model Hartree energy `m_e α_q²`. So the target is
not "add the term" but "measure what it buys and check its form".

## Question

How much of the production β⁻ Q median does the electron term carry, and
does the choice of electron-binding formula matter at today's model error?

## Arms (production binding untouched in every arm)

- `tfsd`: production as committed.
- `off`: `B_el ≡ 0` (term removed).
- `lpt`: Lunney–Pearson–Thibault, Rev. Mod. Phys. 75 (2003) 1021, eq. (A4),
  the formula AME uses: `B_el(Z) = 14.4381 Z^2.39 + 1.55468e-6 Z^5.35 eV`.
  An empirical fit; comparison arm only, never production, never in a proof.

## Checks, fixed in advance

- P1 (sanity): arm `tfsd` reproduces the committed witness's arm_4
  `qbeta_1009_two_mass_subtraction_median_pct` to 1e-30 relative.
- P2 (size): report `median(off) − median(tfsd)` for arm_4, two-mass and
  canonical, 1009 transitions. Expectation from ACCURACY §1b: of order
  0.1 percentage point (term is 0.12 % of Q at high A, 0.74 % at very high A,
  against a 12 % model error).
- P3 (form): report per-Z relative difference of ΔB_el between TFSD and LPT
  for Z = 10…100.
- Decision rule: if `|median(tfsd) − median(lpt)| < 0.05` percentage point,
  the formula choice is immaterial at today's model error and production is
  left as it is. Otherwise the gap is reported to the owner as a choice.
