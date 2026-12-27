---
# qou-sq2r
$schema: bean/1.0.0
title: 'Review cor:spectral-decomposition-qvalue text after the second-row readout moved the six Q_bare values'
status: in-progress
type: task
parent: qou-lpep
priority: normal
tags:
    - needs-owner
    - compute-accuracy
    - second-row-readout
created_at: 2026-12-11T19:30:00Z
updated_at: 2026-12-15T16:00:00Z
targets:
    - 'cor:spectral-decomposition-qvalue'
---

Owner's tap 2026-12-11 19:27Z ("PR + flag block for review").

computations/spectral_decomposition_qvalue_d.py now reads V = z·M21 + M22
(owner ruling 2026-12-11, CorrectedReadout.readout). Q_bare_D (MeV, err vs NNDC):
³H 0.0368 (+97%) → 0.0455 (+145%); ¹⁴C 0.1438 (−8%) → 0.3017 (+93%);
⁶⁰Co 0.0855 → 0.1608, combined 0.3151 (−1%) → 0.5925 (+86%);
⁹⁰Sr 0.0548 → 0.0893, combined −63% → −40%; ¹³⁷Cs 0.1531 → 0.2973 (combined 0, Pauli);
²¹⁰Bi 0.5231 → 0.4465, combined +66% → +41%.

To do: read cor:spectral-decomposition-qvalue and its table / interpretation
siblings (predicted-spectra/spectral-decomposition-qvalue*, observations/qvalue-observation-table-data.ts)
for any claim of agreement that relied on the retired readout (¹⁴C, ⁶⁰Co combined), and
propose wording on a card. No fitting; no choice of ordering or normalisation by residual.

Refs: PR for the producer (stacked on litlfred/qou#13572); result table
/mnt/project-files/beta-decay-second-row-2026-12-11/result.md.

## Finding 2026-12-11 19:55Z (probe computations/probes/qvalue_per_crossing_breakdown_probe.py, branch claude/qvalue-per-crossing-probe-2026-12-11)
Δln P ≈ ln q·(Z − N + 1) at leading order: proton strands give ≈ ln q each, the converting strand
(T_nn^(N−1) → T_mix^(N−1)) gives ≈ (N−1)·ln((1+q⁻²)/2), plus a parity term from T_mix² = ((q+q⁻¹)/2)²·I
that can flip the sign of the converting strand's V. So Q_bare ≈ |Z − N + 1|·ℏ_q·m_e/3 is a cancellation of
two large terms; |·| hides that ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi totals are negative. The readout change moves only the converting strand.

## Finding 2026-12-11 20:25Z: ¹⁴C miss in the production binding arm (branch claude/qbeta-six-benchmarks-production-2026-12-11)
Production arm 4 scores the six benchmarks g.s.→g.s.: ³H +32.6%, ¹⁴C +1503%, ⁶⁰Co +50.5%, ⁹⁰Sr −17.1%, ¹³⁷Cs −4.4%, ²¹⁰Bi −1.4%.
ΔB(¹⁴N − ¹⁴C) = +1.725 MeV vs AME2020 −0.626. Per term: incident-star bond polynomial +4.713 (min(Z,N) 6→7),
explicit kinetic −a_kin_k2(N−Z)²/A +2.292, pairing −2.720, Coulomb −2.560.
Isospin curvature (N−Z)²/A convention: A=10 bond 11.09 + kinetic 8.02 = 19.11; A=14 16.50 + 8.02 = 24.52 MeV;
Danielewicz & Lee 2014 (IAS) a_a ≈ 10 MeV near A ≈ 10.
Derivation trace: a_kin_k2 = ε_F/3 at sphere density r0 = λ_π (8.02 MeV), with no surface factor in the light branch,
whereas the bulk branch uses 2a_kin_fcc/(1+κ_ss A^(−1/3)). The light bond polynomial already weights like bonds by
w_like/pn = 0.788, i.e. it carries a potential symmetry part. No record found of why both are added in the light branch.
Same shape of issue as qou-8d6i §3j–3n (kinetic scale / density, sector-share double count). Any change needs owner's tap.

## Filed 2026-12-15

Filed under milestone qou-lpep (Exposition & paper) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-19 claimed (thread "Finish Δm_np and β-decay readout PRs")
Stale sites on main: `predicted-spectra/spectral-decomposition-qvalue.md` item (i) states the retired first-column readout `z·M[0][0]+M[1][0]`; `-interpretation.md` table (rows for ³H…²¹⁰Bi) and its two summary sentences carry the old Q_bare values (¹⁴C −8.1 %, ⁶⁰Co combined −1.0 %). Second-row values from PR 13596's witness: ³H 0.0455 (+145 %), ¹⁴C 0.3017 (+93 %), ⁶⁰Co 0.1608 / combined 0.5925 (+86 %), ⁹⁰Sr 0.0893 / combined −40 %, ¹³⁷Cs 0.2973 / combined 0 (Pauli), ²¹⁰Bi 0.4465 / combined +41 %. Wording put to the owner on a card; no content edit until answered.

2026-12-26 16:10Z (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): PR #18663 merged (4384d8006c); #13572 and #13596 are closed as replaced by it. Left: the "bare skein baseline" notes in ACCURACY.md rows [5]-[11] and scripts/generate-accuracy-scorecard.py still print the retired readout. The owner ruling of 2026-12-26 (PR #19976) moves that route to fsh-guts, so close this bean when that text is gone.
