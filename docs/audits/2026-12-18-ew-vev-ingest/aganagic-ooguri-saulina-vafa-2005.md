---
doc_id: arxiv-hep-th-0411280v2
title: "Black holes, q-deformed 2d Yang–Mills, and non-perturbative topological strings"
authors: [Aganagic, Mina; Ooguri, Hirosi; Saulina, Natalia; Vafa, Cumrun]
year: 2005
venue: Nucl. Phys. B 715 (2005) 304–348   # volume/pages UNVERIFIED (DOI verified from arXiv listing)
doi: 10.1016/j.nuclphysb.2005.02.035
arxiv: hep-th/0411280
source_url: https://arxiv.org/abs/hep-th/0411280
access: open (arXiv); licence of the arXiv copy not checked
proposed_ref_key: aganagic-ooguri-saulina-vafa-2005
in_references_bib: false   # only aganagic2018 (q-Langlands, different paper)
read_depth: abstract + first ~100k characters of the arXiv PDF (sections 1–5) via WebFetch, 2026-12-18
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: core
slots: [e, q, N12]
---

# AOSV 2005 — q-deformed 2D Yang–Mills (ingest summary)

*Fair-use summary written by the ingesting agent; no text copied. All formulas below are restated in our own notation;
equation numbers refer to the arXiv v2 PDF.*

## Summary

The paper counts BPS bound states of D4–D2–D0 branes on a local Calabi–Yau that is a rank-2 bundle
O(p+2g−2) ⊕ O(−p) over a genus-g Riemann surface Σ_g. The D4 world-volume theory reduces to a
**q-deformed Yang–Mills theory on Σ_g**. Its partition function is a sum over U(N) representations R of
(quantum dimension)^{χ(Σ_g)} times a Casimir weight q^{(p/2)C₂(R)} and a θ-weight e^{iθC₁(R)} (§3.2, eqs. 3.11–3.13).
At large N the sum factorises into chiral × antichiral blocks (§5), the vacuum block reproducing the closed
topological string, the other blocks D-brane insertions — the q-analogue of Gross–Taylor chiral factorisation.

## Key results (usable ones only)

| locator | statement (paraphrase) | domain / evidence | use for QOU | target |
|---|---|---|---|---|
| §3.2, eq. (3.12) | Z(Σ_g) = α · Σ_R S_{0R}^{2−2g} q^{(p/2)C₂(R)} e^{iθC₁(R)}, S_{0R} = S₀₀·dim_q R | math-phys, analytic derivation, in-paper | one partition function carries a **power χ of a quantum dimension**, a **Casimir power of q**, and a sum over carriers — the three tree slot types e, q, [n] | `ident:electroweak-vev-fixed-point` (tree T_EW) |
| eq. (3.11) | dim_q R = Π_{i<j} [R_i−R_j+j−i]/[j−i], with [x] = q^{x/2} − q^{−x/2}, q = e^{−g_s} | math, definition | for U_q(sl2) spin j this is [2j+1]; **[4][6][8] = dim_q of spins 3/2, 5/2, 7/2**; **[2]/2 = dim_q V / dim V of the doublet** | N12 carrier reading; dressing e |
| §3.2 (pants gluing) | genus-g answer obtained by sewing 2g−2 pairs of pants (each a 1/dim_q factor) and caps (1/S₀₀) | math-phys, in-paper | **a pair of pants (χ = −1) with boundary colours R₁,R₂,R₃ has the internal-trivial (vacuum) term S₀₀² · dim_q R₁ · dim_q R₂ · dim_q R₃** (from S_{R0} = S₀₀ dim_q R) — a product of three quantum dimensions, i.e. the shape of [4][6][8] | new attack (see README, attack 1) |
| §3.1, eq. (3.9) | regularisation ambiguity of Z is of the form a·χ(Σ) + b | analytic | the zero-mode/constant term of the vev formula is exactly the kind of term the theory leaves scheme-dependent: warns that 1/π must be derived, not read off | z slot |
| §5.1, eqs. (5.5–5.6) | U(N) rep = SU(N) rep + r columns; C₂ shifts by m²/N, dim_q unchanged | math | bookkeeping when trying q^{pC₂/2} as the single factor q | q slot |

**Convention warning (checked by hand).** AOSV's [x] = q^{x/2} − q^{−x/2}. With q_AOSV = Q², AOSV's dim_q equals QOU's
[n]_Q = (Q^n − Q^{−n})/(Q − Q^{−1}), and q_AOSV^{(p/2)C₂} = Q^{p·C₂}. For SU(2) spin j, AOSV's C₂ = 2j(j+1) (from
C₂ = k_R + N|R| − |R|²/N with N = 2, one row of 2j boxes). So **a single factor Q from the Casimir weight needs p = 1/(2j(j+1))**,
never an integer (j = ½ gives p = 2/3). For U(2) fundamental C₂ = 2 → p = 1/2. A single Q can come from the θ-term
e^{iθC₁} only if θ is set ∝ i·g_s, which is a free parameter. *Scope-(a) negative*: AOSV's Casimir weight does not by itself
give the bare factor q of the tree at integer p.

## This paper's Lean (targets QOU would want)

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | For every n ≥ 1, the quantum dimension of the n-dimensional irrep of U_q(sl2) equals [n]_q (QOU convention). | `theorem qdim_sl2_irrep (n : ℕ) : qdim (V n) = qInt n` | needs_lean_proof (check corpus for an existing `qInt` lemma first) |
| L2 | AOSV ↔ QOU convention: (Q^{n}−Q^{−n})/(Q−Q^{−1}) = (q^{n/2}−q^{−n/2})/(q^{1/2}−q^{−1/2}) when q = Q². | `theorem aosv_qInt_conv (Q : ℝ) (hQ : 0 < Q) (n : ℕ) : …` | easy; field_simp |
| L3 | Pants vacuum term: if S_{R0} = S₀₀·dim_q R for all R, then the R = 0 term of Σ_R S_{R₁R}S_{R₂R}S_{R₃R}/S_{0R} equals S₀₀²·dim_q R₁·dim_q R₂·dim_q R₃. | `theorem pants_vacuum_term …` | trivial algebra; useful as named bridge |
| L4 | No integer p makes the SU(2) Casimir weight Q^{p·2j(j+1)} equal Q¹ for j ∈ ½ℕ, j > 0. | `theorem casimir_weight_not_single_q (j : ℚ) (p : ℤ) (hj : 0 < j) (h2j : (2*j).den = 1) : p * (2*j*(j+1)) ≠ 1` | needs_lean_proof (decidable: 2j(j+1) ≥ 3/2 and for j=½ it is 3/2) |
| L5 | (Cited, AOSV §3.2) Z^{qYM}(Σ_g) = α Σ_R S_{0R}^{2−2g} q^{pC₂/2} e^{iθC₁}. | `class AOSVqYMPartitionHypothesis : Prop` with doc comment `Cited result: arxiv-hep-th-0411280v2#eq:3.12` | cited-result escalation; physics, not provable in Mathlib |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `aganagic-ooguri-saulina-vafa-2005` | not in references.bib |
| new-remark | `ident:electroweak-vev-fixed-point` | record the reading [4][6][8] = Π dim_q(spins 3/2,5/2,7/2) and [2]/2 = dim_q/dim of the doublet as a *reading*, with the pants vacuum term as the candidate structure; say it is not a derivation |
| aid-proof (attack) | `ewTreeF_bar_invariant_imp` / factor q | L4 shows the Casimir weight cannot supply q at integer framing; record as scope-(a) negative alongside Agent D's framing refutation |

## Was anything useful?

**Yes — core.** It supplies a concrete, standard object (q2DYM pants amplitude) in which a product of three quantum
dimensions appears with a χ-power dressing; this is the best structural candidate seen so far for the tree's [4][6][8] and e
(Agent A's rule e = n − 2 = −χ(S² minus n discs) is the pants Euler characteristic for n = 3). It does **not** supply the bare
factor q (L4) and does not touch the loop sign or κ. Moves: **e, N12 (strongly suggestive), q (negative)**.
