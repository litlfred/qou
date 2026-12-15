---
# qou-asep
$schema: bean/1.0.0
title: 'EPIC: ASEP reading of the corpus Hecke algebra (exclusion process, hop ratio q^2)'
status: in-progress
type: epic
priority: high
created_at: 2026-11-30T13:20:00Z
updated_at: 2026-12-14T23:38:45Z
parent: b9cj
---

Owner, 2026-11-30, verbatim: "epxlore the ASEP too". Research child session_01EucfRqDJ54PGNzSPcZY6uU (coordinator session_01EucfRmMzrEARLFNgZfhwsQ). Draft PR https://github.com/litlfred/qou/pull/10498. Audit docs/audits/2026-11-30-asep-hecke-exploration.md. Probe computations/asep_hecke_probe.py (A1-A10 PASS). Lean QOU/BraidsAndKnots/HeckeASEP.lean (9 theorems, sorry-free).

Origin: nu_q child probe C8 (PR #10495): the corpus Hecke relation is two-site ASEP with p/r = q^2, sigma/q the unique stochastic normalisation.

Headline results:
- R1 (Lean). Sufficiency was already in the corpus (TensorMarkovModel.trace_markov, qou-ssz6); the converse and the stochastic gauge are new. Markov property on the exclusion space forces site fugacity t = q^2 and z = z_D. R1b: m local states force z_m = q^m/[m]_q (sl_m point); D is m = 2.
- R2: tr_D = Bernoulli(rho_D) average of return amplitudes, rho_D = z_D/q.
- R3: -Li2^q(-x) = h ln Xi, with Xi the grand partition function of the reflecting-ASEP blocking measure, sites at half-integers (identity exact; reading conjecture).
- R4: gap N-independent; infinite-volume gap = hbar_q^2 (Lean).
- R5: self-duality; k=1 = Gaertner microscopic Cole-Hopf.
- R6: XXZ Delta = [2]_q/2 (already in the corpus: TLIsXXZChain.lean).
- R7: type-B boundary relation iff s0 ~ B - alpha.

Children: qou-asp1..qou-asp8.

2026-12-01T00:20Z: PR #10498 merged (owner). qou-asp1 is completed; qou-asp2..asp8 stay open as follow-ups.
