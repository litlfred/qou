---
# qou-sq2r
$schema: bean/1.0.0
title: Review cor:spectral-decomposition-qvalue text after the second-row readout moved the six Q_bare values
status: todo
type: task
priority: normal
tags:
    - needs-owner
    - compute-accuracy
    - second-row-readout
created_at: 2026-12-11T19:30:00Z
updated_at: 2026-12-11T19:55:00Z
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
