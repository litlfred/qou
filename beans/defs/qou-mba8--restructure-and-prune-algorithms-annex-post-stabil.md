---
# qou-mba8
$schema: bean/1.0.0
title: 'Post-Stabilization Algorithms Annex Overhaul & Prior-Art Pruning (app:mass-binding-algorithms + Scattered Algorithm Blocks)'
status: completed
type: task
priority: high
created_at: 2026-11-23T20:04:00Z
updated_at: 2026-12-29T08:20:00Z
parent: qou-s028
blocked_by:
    - qou-qzvs
    - qou-udad
    - qou-h6ef
    - qou-5lct
---

## Goal (Gated Until Active Derivations Stabilize)

Once the in-flight derivation wave (`qou-qzvs`, `qou-udad`, `qou-h6ef`, `qou-5lct`, and `Q-Gap-1..6`) lands and stabilizes, audit `folio/quantum-observable-universe/appendix-mass-binding-algorithms/` (`19` `.md` blocks: `mba-intro`, `mba-chain-map`, `mba-step01..11`, and `5` `mba-sidecar-*` blocks) alongside scattered algorithm blocks in Chapter 12 (`nuclear-reduction-algorithm`, `universal-ilp-algorithm`, `groebner-reduction-methods`, `atomic-nf-witness-procedure`, `step-lp-verification`), Chapter 13 (`mass-identity`), and adjacent computational appendices (`appendix-nf-witnesses` [4 blocks], `appendix-transfer-matrices` [45 blocks], `appendix-knot-operations*` [15 blocks]), **present concrete consolidation/pruning options to the owner (`AskUserQuestion` with full 6-part framing)**, and rebuild a smaller, consistent, tightly structured Algorithms Annex containing **ONLY what is genuinely new, QOU-specific, or non-standard**.

## Core Diagnosis

1. **Re-deriving Standard Literature Algorithms as Boilerplate:**
   - `mba-step02-gs-reduction` re-states standard Hecke Gröbner-Shirshov word reduction (Bokut-Shiao 2001; Kang-Lee-Lee-Oh 2002 Prop. 4.3).
   - `mba-step03-markov-trace` re-states standard inductive Hecke/Temperley-Lieb Markov trace evaluation (Jones 1987; Geck-Lambropoulou 1997; Orellana 1999).
   - `mba-step05-wedderburn` re-states standard seminormal Young-Hoefsmit representation matrices (Hoefsmit 1974; Ram 1991) and symmetry-reduced block-diagonal SDP decomposition (Gatermann-Parrilo 2004).
   - `mba-step07-gb-filtration` re-states standard Buchberger / Conti-Gianni (1991) / Sturmfels-Thomas (1997) toric Gröbner reduction.
   - `mba-step10-confinement-sdp` re-states standard arbitrary-precision primal-dual interior-point solving (`clarabel-mpfr` Goulart-Chen 2024; SDPB Simmons-Duffin 2015) and standard complementary-slackness dual certification.
2. **Stale / Inconsistent Pipeline Ordering & Repo-Jargon Leaks:**
   - Flat `Step 01 .. Step 11` numbering plus an ad-hoc `sec:mba-sidecars` dump (`mba-sidecar-delta-lambda-closure`, `mba-sidecar-mirror-cancellation`, `mba-sidecar-isovector-chiral-residue`, `mba-sidecar-ck-truncation-ladder`) mixes core algorithms, historical sidecar workarounds, and open obstructions, and lags behind stabilized Nakayama-twisted Frobenius (`F3`), solver-free `(1^3)` radical shadow-price evaluation (`ECatLPDualRadical`), and the 5-Layer `ConfinementLayer` (`L_0..L_4`) recursion.
   - Duplicates overlapping algorithm prose in Chapter 12 (`universal-ilp-algorithm`, `groebner-reduction-methods`, `step-lp-verification`).

## Required Workflow When Unblocked

1. **Block-by-Block Classification Audit:**
   - Classify every block in `app:mass-binding-algorithms` + Ch. 12 algorithm blocks into:
     * **Prune / Compress to Citation + Convention Pin:** Standard textbook/prior-art machinery (cite Kang-Lee-Lee-Oh, Geck-Lambropoulou, Hoefsmit, Gatermann-Parrilo, Sturmfels-Thomas, Goulart-Chen/Simmons-Duffin, state QOU's exact parameter convention `h = q - q^{-1}`, `z_D = q^3/(q^2+1)`, `workdps = 80`, and drop redundant derivations).
     * **Retain & Standardize (QOU-Unique Delta Only):** Only the genuinely non-standard QOU constructions — e.g., Convention-D degenerate radical / solver-free `(1^3)` shadow-price extraction, Nakayama-twisted Frobenius pairing at `q != 1`, Bring-surface / Jackson `q^{-2}` integral evaluation at `q_0`, the 5-Layer `ConfinementLayer` (`L_0 -> L_4`) input/output contract, and exact rational/interval Lean `.witness.json` dual-slack verification.
     * **Relocate Obstructions:** Move non-algorithmic physics obstructions (`mba-sidecar-*`) out of the algorithms annex to their proper home chapters or retire superseded ones.
2. **Present Structured Options (`AskUserQuestion`) Before Editing:**
   - Present 3-4 concrete structural options (e.g., compact 5-page QOU-Delta Annex organized by `L_0..L_4` + Witness Verification vs. folding into Ch. 12/13 and retiring `app:mass-binding-algorithms` vs. unified Computational Specification Appendix merging `MBA` + `NF-witnesses`), with exact line/page savings, cross-reference blast radius, and uniform Input/Output/Complexity/Precision algorithm templates.

Read-only audit & 6-part AskUserQuestion options brief completed on origin/claude/annex-mba-consolidation-options-20261123 (196f34d7152); caught ram1991 & hoefsmit1974 DOI/author bugs.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T15:30Z — epic-owner triage (thread "Drain swarm handover epics")
Re-read against main 801f7d798f. Nothing an agent can close here without an owner choice: gated on the derivation wave settling; the annex prune needs an owner card per block class. Left in-progress under the epic owner for tracking; no new compute run.

## 2026-12-29T08:20:00Z completed (thread "Drain swarm handover epics", owner "go" 2026-12-29 08:16Z)
Done: read-only re-audit (130 blocks) and the owner's split into four appendices (card 2026-12-27 18:19Z, "Split into four appendices": B, H, I, J) merged in PR #20828; flag 1 withdrawn in PR #21097 (the Lean ref resolves to a content-block sibling). Flags 2 and 4 correct as written; flag 3 (30 refs not_checked) is a lean-direct pass, not an annex defect.
