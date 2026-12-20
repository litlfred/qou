---
doc_id: arxiv-1208.0031v2
title: "On the physical mechanism underlying Asymptotic Safety"
authors: [Nink, Andreas; Reuter, Martin]
year: 2013
venue: JHEP 01 (2013) 062   # venue from DOI prefix; volume/article no. UNVERIFIED
doi: 10.1007/JHEP01(2013)062
arxiv: "1208.0031"
source_url: https://arxiv.org/abs/1208.0031
access: open (arXiv)
proposed_ref_key: nink-reuter-2013
in_references_bib: false
read_depth: abstract + §§1–2 of the arXiv PDF (WebFetch 2026-12-18)
also_covers: "Nielsen 1981 (Am. J. Phys. 49, 1171) and Hughes 1980/1981 (paywalled) — this paper restates their para/diamagnetic decomposition; it is the open proxy."
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: supporting
slots: [s]
---

# Nink–Reuter 2013 — paramagnetic dominance and asymptotic safety (ingest summary)

*Fair-use summary in our own words.*

## Summary

The authors split the inverse propagator of fluctuations into a covariant Laplacian (orbital, **diamagnetic**, screening)
and an ultralocal curvature/field-strength potential (spin, **paramagnetic**, antiscreening). They review the flat-space
gauge-theory case (§2) and then show that in gravity above d = 3 the paramagnetic term dominates, giving asymptotic safety.

## Key results

| locator | statement | domain / evidence | use for QOU | target |
|---|---|---|---|---|
| eq. (2.1), (2.16) | massless charged spin-S field with g = 2: β₀ ∝ −(−1)^{2S}[(2S)² − 1/3], split into paramagnetic (2S)² and diamagnetic −1/3 | analytic; attributed to earlier work (Nielsen, Hughes — not named in the read part) → evidence_location: elsewhere | **a per-field sign rule needing no matter content** | loop sign s |
| eq. (1.5)/(2.15) | Yang–Mills: β_{g²} ∝ −N[12 − 2 + 1] (para, dia, ghost) | analytic, elsewhere | antiscreening of a self-interacting carrier is paramagnetic | s |
| eq. (2.6), §2.3 | QED: β_{e²} ∝ +[1 − 1/3]; scalar QED has no paramagnetic term but still β₀ > 0; without the (−1)^{2S} statistics factor QED would be asymptotically free | analytic | statistics and spin enter separately: **neither a pure (−1)^F rule nor a pure spin rule gives both signs** — matches Agent B's refutation of the statistics rule | s, Agent B |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | For S ∈ {0, ½, 1}: b(S) := −(−1)^{2S}((2S)² − 1/3) takes values 1/3, 2/3, −11/3: scalars and spinors share one sign, the vector the opposite sign (checked by hand; fix the overall convention against eq. (2.1) before stating). | `theorem nielsenHughes_values : b 0 = 1/3 ∧ b (1/2) = 2/3 ∧ b 1 = -11/3` | easy (norm_num); check sign convention against eq. (2.1) before stating |
| L2 | Para/dia split: (2S)² − 1/3 = para(S) + dia, para(1) = 4 > |dia| = 1/3 (paramagnetic dominance for vectors). | `theorem para_dominates_vector : (4:ℚ) > 1/3` with named defs | easy; value is the named decomposition |
| L3 | (Cited) eq. (2.1) as hypothesis. | `class NielsenHughesSpinRuleHypothesis : Prop` doc `Cited result: arxiv-1208.0031v2#eq:2.1` | escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `nink-reuter-2013`, `nielsen1981-af-spin`, `hughes1980`, `hughes1981` | none in references.bib |
| aid-proof (partial) | Agent B `LoopSignGrading.lean`; audit 2026-12-13 channel C3 | gives the matter-free per-field sign lemma; still needs the named premise "the vev loop is the carrier self-loop" |

## Was anything useful?

**Supporting.** It is the clean open statement of the spin rule, so a QOU lemma can cite a result rather than the textbook.
It does not decide which fields run in the vev loop. Moves: **s (gives the lemma; premise stays open)**.
