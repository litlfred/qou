---
# qou-ihyq
$schema: bean/1.0.0
title: 'Formalise the Halverson–Ram branching rule for the Hoefsmit module (blockwise action hypotheses h₁, h₂)'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-22T18:20:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/mass-endomorphism/hecke-branching-trace-decomposition. Lean proves the trace decomposition given that β_1, β_2 act blockwise as ρ_μ(β_1)⊗1 and 1⊗ρ_ν(β_2) (hypotheses h₁, h₂) over any comm ring. Existence of that decomposition for the Hoefsmit module at generic q is cited (Halverson–Ram Thm 2.4). Also: the old dead class HeckeBranchingTraceDecomposition is still in the Lean; retire it via fsh-guts.

## Done when

Lean instantiates h₁, h₂ for the Hoefsmit module at generic q; the citation becomes a proof.

## Progress

- 2026-12-11: the dead class HeckeBranchingTraceDecomposition (q : ℝ) and branch_trace / branch_trace_character removed from the Lean sibling; original archived at fsh-guts/retired-lean/hecke-branching-trace-decomposition-class-2026-12-11/ (qou branch claude/vol-i-ii-follow-ups-2026-12-11). Remaining: instantiate h₁, h₂ for the Hoefsmit module at generic q.

## Fill-lean 2026-12-11 (qou PR #13694, branch claude/fill-lean-F1-2026-12-11)

Instantiating h1, h2 for general (n, m) needs a Hecke LR branching basis (in the seminormal basis H_m acts on skew tableaux); only m = 1 is reachable now (compress_seminormalRep_heckeIncl). Dead-class retirement done in #13565.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

2026-12-22 17:30Z CLAIM (round-5 lane R5-portcap-hecke-cited), thread "Restate the three-strand port cap", session_01Qmmkt85ToaaBtxQ34JPSN2. Plan: instantiate h1, h2 for m = 1 (second factor one strand) from SeminormalBlockTrace / SeminormalBlockEquality (block-preserving + compress); general m needs a skew seminormal module plus its LR decomposition (owner card pending on whether to split it into a new bean). Branch claude/ihyq-branching-m1-7rv0kw. ETA 2026-12-23 18:00Z; failure deadline 2026-12-24 12:00Z.

2026-12-22 19:10Z m = 1 DONE on branch claude/ihyq-branching-m1-7rv0kw (PR waits on the owner card): HeckeTemperleyLieb/HoefsmitBranchingOneStrand.lean (branchedBasis: SYT λ ≃ Σ corners c, SYT(λ∖c) × Unit) and, in the block sibling, seminormal_heckeIncl_branched (h1), seminormal_scalar_branched (h2), hecke_branching_trace_decomposition_one_strand. Ring-first (CommRing, GenericUnits q), no sorry, standard axioms; 14 strangler ratchets clean (matrix-use baseline shrank 20 -> 19 on the sibling); paper preflight pass. Remaining for "Done when": m >= 2 needs a skew seminormal module and its LR decomposition.

2026-12-22 18:20Z: owner card "PR; one-strand case now": m = 1 in PR #17491 (issue #17489); general m split to qou-ihy2. Closed.
