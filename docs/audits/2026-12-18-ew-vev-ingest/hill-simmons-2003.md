---
doc_id: arxiv-hep-ph-0203079
title: "Strong dynamics and electroweak symmetry breaking"
authors: [Hill, Christopher T.; Simmons, Elizabeth H.]
year: 2003
venue: Phys. Rep. 381 (2003) 235–402   # pages UNVERIFIED
doi: 10.1016/S0370-1573(03)00140-6   # UNVERIFIED
arxiv: hep-ph/0203079
source_url: https://arxiv.org/abs/hep-ph/0203079
access: open (arXiv)
proposed_ref_key: hill-simmons-2003
in_references_bib: false
read_depth: first ~100k characters (§§1–2 and part of 3); §§3.4–4 (walking SD, top condensation) and App. B (NJL) were NOT reached
also_covers: "open proxy for Pagels–Stokar 1979 (PRD 20, 2947) — eq. (2.28) restates its log form. BHL 1990 and MTY 1989 are paywalled; this review's §4.1 covers them but was not reached."
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: supporting
slots: [κ, c]
---

# Hill–Simmons 2003 — strong dynamics and EWSB (ingest summary)

*Fair-use summary in our own words; partial read.*

## Summary

Physics Reports review of dynamical electroweak symmetry breaking: technicolor and its QCD scaling rules, extended and
walking technicolor (Schwinger–Dyson analysis), top condensation (NJL, BHL, MTY), topcolor and topcolor-assisted technicolor,
with phenomenology.

## Key results (read part only)

| locator | statement | domain / evidence | use for QOU | target |
|---|---|---|---|---|
| eq. (2.28) | Pagels–Stokar (log form): f² = (N_c/4π²) m₀² ln(M²/m₀²), m₀ the dynamical mass, M the NJL cutoff | analytic; original elsewhere (Pagels–Stokar 1979) | the standard "v from a dynamical mass" formula: **transcendental (log), with loop factor N_c/(4π²)**; QOU's cubic has loop factor H = [2]/(8π) (one power of π) and no log | κ, H, Agent C (PR-3) |
| eq. (2.29) | condensate ⟨Q̄Q⟩ = (N_c/8π²) m₀ M² | analytic, elsewhere | context | — |
| eqs. (2.38)–(2.39) | technicolor scaling: F_T ≈ √(N_T/3)(Λ_T/Λ_QCD) f_π, v = √N_D F_T | analytic scaling, in-paper | v as a multiple of a confinement scale (cf. v = N_v m_p) but with free N_T, Λ_T | κ |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | The Pagels–Stokar loop factor N_c/(4π²) differs from QOU's H = [2]/(8π) for every rational N_c and rational [2]: N_c/(4π²) = r/(8π) with N_c, r ∈ ℚ₊ would force π = 2N_c/r ∈ ℚ. | `theorem ps_loopfactor_ne_H (Nc r : ℚ) (hN : 0 < Nc) (hr : 0 < r) : (Nc:ℝ)/(4*π^2) ≠ r/(8*π)` via `irrational_pi` | needs_lean_proof; easy |
| L2 | (Cited) eq. (2.28). | `class PagelsStokarLogFormHypothesis : Prop` doc `Cited result: arxiv-hep-ph-0203079#eq:2.28` (and original Pagels–Stokar 1979) | escalation |

(L1 uses that q₀ is a fixed rational in the corpus; with [2]_{q₀} rational the statement applies.)

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `hill-simmons-2003`, `pagels-stokar1979` | not in references.bib |
| new-remark | Agent C P_res / κ discussion | every flat-space gap equation in this review carries ln(Λ/m) and N_c/(4π²); a log-free cubic with one 1/π is outside this family — say so explicitly |

## Was anything useful?

**Supporting.** Gives the citable form of the Pagels–Stokar relation that Agent C tested (and refuted as a reading) and the
technicolor scaling rules. Nothing in the read part yields a polynomial gap equation. §4.1 (BHL/MTY) not reached — a
follow-up read with offset should extract the BHL compositeness conditions if Carl wants them quoted. Moves: **κ (negative
evidence for the log family), H (L1 negative)**.
