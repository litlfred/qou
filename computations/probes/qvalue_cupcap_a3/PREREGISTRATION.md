# Preregistration: the ³H → ³He Q-value on the corpus cup–cap nucleus, order-free

**Date:** 2026-12-19. **Thread:** "Finish Δm_np and β-decay readout PRs". **Owner:** 12:06Z
"Do it properly consistently with all corpus. We do γγ and ILP" (replaces the half-twist idea,
which was never run). **Scope:** probe only. Nothing is wired. AME and CODATA values are
comparison only.

## Why this replaces the comb-word readout

`computations/probes/qvalue_skein_ordering_sensitivity/` showed the skein Q readout depends on
nucleon order (³H: 16.8 % between orders; ⁹⁰Sr: ×19.8). The cause is the comb word of
`thm:markov-trace-factorization`: relabelling nucleons there is not a conjugation. The corpus
nucleus is built differently and handles labelling by an average, so no order is chosen.

## Construction (all pieces already ruled; nothing new is chosen)

- 3A quark strands; bond word the Temperley–Lieb cup–cap e = q − σ (ruling 2026-12-07).
- Port rule P1: every quark strand carries at most one bond (`ThreeStrandPortCapDerivation.lean`);
  the q-ILP ground state is the cost-0 bond state (ruling 2026-12-04, "reading-3 ILP pick is the
  ground state"). For A = 3 the bond graph is the triangle K₃ (most bonds under P1).
- Convention-D two-row Markov trace, proton pin; strand choices averaged uniformly
  (`S3HaarUniformThreePortPlacement.lean`).
- Labelling: relabelling average over the A! = 6 orders (bean qou-3q7t), primary weight
  q^{2ℓ(v)}/[3]_{q²}! (q-divided power, ruling 2026-12-04), uniform arm also reported.
- Transport over/under is the open orientation bit; both reported, neither chosen.
- Inputs read, not recomputed: `computations/probes/cupcap_cycle_term/k3_port_rule.out.json`
  (arb, 200 bits; PR #13472 Addendum 2).

## Readout

Q_model(³H→³He) = (m_n − m_p − m_e) + B_s(³He) − B_s(³H),

with m_p, m_n from `canonical_mass.proton_neutron_mass_mev()` (scored D1 = A Q_β, Conditional
on C1–C3), m_e = CAL-1, and B_s the strong (bond-network) binding. The atomic-electron binding of
hydrogen (13.6 eV) is below the precision of every other term and is left out, stated here.

**No Coulomb term.** The corpus has no derived Coulomb energy at A = 3 (the production rows start
higher, and the A = 3 audit is "strong part only"). It is not chosen here. The readout is
reported as the strong-part Q, with the gap to the measured Q stated, not filled.

## Predictions (recorded before computing)

- **P1 (order-free by construction).** The reported Q uses only the relabelling-averaged B_s; the
  per-order spread of B_s(³He) − B_s(³H) over the 6 × 6 order pairs is reported as a diagnostic.
  Forecast: spread under 0.1 MeV (per-order L lies in 3.004–3.031 ln[2]_q).
- **P2 (size).** Forecast: Q_model ≈ (m_n − m_p − m_e) + 0.015 to 0.025 MeV ≈ 0.79–0.80 MeV,
  against the measured 0.01859 MeV, i.e. off by about the ³He Coulomb energy. This is a
  scope-(a) statement about the strong part alone, not a refutation of the route.
- **P3 (arm and transport).** Primary vs uniform differ by under 0.01 MeV; over vs under by
  under 0.02 MeV.

No outcome is tuned. Failed forecasts are reported as found. Arithmetic: mpmath, 60 digits.
