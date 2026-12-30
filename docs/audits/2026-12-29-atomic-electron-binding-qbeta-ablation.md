# Atomic electron binding in the production β⁻ Q: already in, worth 0.18 points

Date 2026-12-29. Accuracy-map target 3. Preregistration:
`computations/nuclear/PREREGISTRATION_atomic_electron_binding_qbeta_ablation.md`.
Probe: `computations/nuclear/atomic_electron_binding_qbeta_ablation_probe.py`;
witness `computations/nuclear/atomic-electron-binding-qbeta-ablation.witness.json`
(2/2 assertions pass).

## Correction to the accuracy map

The accuracy map (2026-12-29, §4 row 3) listed the electron-binding term as missing
from heavy β Q. It is not missing. The production producer
`lipkin_nogami_shared_core_qbeta_qalpha_probe.py` adds
`ΔB_el = B_el(Z+1) − B_el(Z)` to every composite β⁻ Q (two-mass and canonical
routes) and `B_el(Z−2) + B_el(2) − B_el(Z)` to every Q_α. `B_el` is the
Thomas–Fermi + Scott + Dirac–Schwinger total binding of the neutral atom on the
model Hartree energy `m_e α_q²`. ACCURACY §1b point 4 said "a model that omits it";
it now also says the production row includes it and gives the ablation.

## Literature

- Total electron binding used by AME: Lunney, Pearson, Thibault, Rev. Mod. Phys. 75
  (2003) 1021, eq. (A4): `B_el(Z) = 14.4381 Z^2.39 + 1.55468e-6 Z^5.35 eV` (fit to
  Hartree–Fock–Dirac total energies; already cited in `scripts/ame2020-single-source.py`).
- Thomas–Fermi `Z^(7/3)`, Scott `Z²/2` and Dirac–Schwinger `Z^(5/3)` terms: the
  standard asymptotic expansion of the neutral-atom energy (Schwinger 1981; Lieb–Simon
  1977 for the leading term). This is what production uses; it has no relativistic
  term, which is why it falls below LPT at large Z (table below).
- The `34.3 Z^1.39 eV` in ACCURACY §1b is the derivative of the LPT leading term
  (`2.39 × 14.4381 = 34.5`), not a separate formula.

## Results (arm_4, the production arm; 1009 transitions)

| Arm | β⁻ Q two-mass median | canonical median | Q_α median (1051) |
|---|---:|---:|---:|
| production (TFSD) | 11.966 % | 9.716 % | 17.934 % |
| term off | 12.143 % | 9.720 % | 17.441 % |
| AME formula (LPT), comparison | 11.979 % | 9.715 % | 17.997 % |

- P1: the TFSD arm reproduces the committed production witness exactly (relative 0).
- P2: the term is worth **0.18 percentage points** on the two-mass median and
  0.004 on the canonical route. The accuracy map's 0.12–0.74 % is the term's size
  relative to Q; against a 12 % model error it moves the median only this much.
- Q_α gets **worse** with the term (17.44 → 17.93 %). The term has the correct sign
  (atomic-mass Q_α = Q_nuc + B_el(Z−2) + B_el(2) − B_el(Z)), so this is the binding
  model's error lining up against it, not a reason to drop it. Read: correct terms do
  not always reduce a median while larger errors remain.
- P3 (form): TFSD vs LPT ΔB_el differs by −3 % at Z = 10–30, −6 % at Z = 50,
  −13 % at Z = 80, −21 % at Z = 100 (missing relativistic term).
- Decision rule (preregistered): |LPT − TFSD| on the two-mass median is 0.012 points,
  below 0.05, so the formula choice is immaterial at today's model error. Production is
  left unchanged.

## What this does not do

No proof changes; LPT stays a comparison arm. Status of the β⁻ row is unchanged
(Selected). Adding a relativistic correction to TFSD would close the high-Z gap but
moves the median by about 0.01 points; not worth doing until binding improves by
roughly tenfold.

## Strand reading (proposal, from the accuracy-map thread)

The Z electrons are charged strands linked to the charge-Z nuclear bundle, making
the term an electric cluster term outside the nucleus. A Lean conjecture class
stating that this term is one additive connected-cluster term (on
`MathlibExt/PairTerms.lean` and the new `prop:strands-split`, PR 21588) would be the
formal home for it. That is not written here; it would be a math PR, so it is offered
to the owner.
