---
# qou-uisz
$schema: bean/1.0.0
title: Fill missing narrative proofs in the QOU paper
status: in-progress
type: epic
priority: high
tags:
    - narrative-proof
    - github-issue
created_at: 2026-11-29T14:51:08Z
updated_at: 2026-12-22T11:22:36Z
parent: qou-lpep
targets:
    - 'prop:coend-ribbon-functional'
---

305 of 804 provables (theorem/lemma/proposition/corollary) have no narrative Markdown proof. Detected by the platform rule provable-narrative-proof (litlfred/folio-assistant-sci#252, warning level). Inventory: /mnt/project-files/narrative-proofs-2026-11-29/report.md and gaps.tsv. Rule: no empirical or numerical claim may enter a proof; a provable whose only support is a comparison with measurement is reclassified, not given a proof. A Lean proof does not stand in for the narrative one. Requested by litlfred 2026-11-29.

## checkpoint: qou-uisz voice-fix swarm 2026-11-29T15:17Z (handover)

Holder: thread "Fill missing narrative proofs and review voice" (session_01Qmmkt7CWw3hexY4H7eEsjK). Owner asked 15:00Z: fix all voice findings with a swarm, align proofs to Lean and result statements; maths changes need per-item owner OK.

1. Children / dispatch lines:
   - Do bean qou-20b9 on branch claude/project-thread-n8icnu of repo litlfred/qou. (voice fixes; issue #10343; in progress)
   - Do bean qou-egxs on branch claude/narrative-proof-links of repo litlfred/qou. (todo)
   - Do bean qou-vk6f on branch claude/narrative-proof-triage of repo litlfred/qou. (todo)
   - qou-h8qj, qou-9wwu, qou-pf2z, qou-38qs (write proofs by chapter), qou-9elo (gate) — todo, need triage first.
2. In flight: 8 fix agents over the 504 proofs, base origin/main f4ed0caabbcf56bad061873b13ee055e84684915. Inputs: scratchpad batches fix-1..8.json (copies of the review batches in /mnt/project-files/narrative-proofs-2026-11-29/voice-review/batch-N.json). Outputs: /mnt/project-files/narrative-proofs-2026-11-29/fix/batch-N.json (owner items, alignment verdicts, changes). Batches 1,2,6,7 done at 15:17Z; 3,4,5,8 running. Edits are uncommitted in the thread's container checkout until pushed.
   Remaining after the swarm: add each new rem:*-comparison block to its chapter manifest (<chapter>/<chapter>.ts blocks[]), run scripts/run-validate.ts, commit, push, draft PR for #10343.
3. Excluded: no mathematical edits by agents (owner items listed in fix/batch-N.json instead). Platform rule provable-narrative-proof is folio-assistant-sci#252 (draft, CI green).
4. Lease table: | /home/claude/qou (container) | claude/project-thread-n8icnu | — | this thread | none |
If this thread stops before pushing: re-run the fix swarm from the voice-review JSON; the fix/batch-N.json files record what each agent changed.

## checkpoint: qou-uisz 2026-11-29T15:35Z
Voice-fix swarm finished; all 8 batches recorded in /mnt/project-files/narrative-proofs-2026-11-29/fix/. Pushed as qou PR #10349 (draft, branch claude/project-thread-n8icnu, head ea0a5c6). Owner items (58 math-error, 111 not-a-proof, 11 empirical-needed, 11 citation, 392 misalignment) in /mnt/project-files/narrative-proofs-2026-11-29/owner-items.md; next work is per-item maths fixes (owner allowed auto PRs until 2026-11-30 03:20Z).


## Checkpoint 2026-11-29 15:45Z (swarm manager, session_01Qmmkt7CWw3hexY4H7eEsjK)
#10349 merged (b5e77ee). In flight: batch 1 maths errors, bean qou-yt3w.
Dispatch lines: Do bean qou-yt3w on branch claude/narrative-proof-mathfix-2026-11-29 of repo litlfred/qou. (4 agents, math-1..4)
Next: batch 2 (111 non-proofs), batch 3 (statement + Lean mismatches). Excluded routes: no .lean edits in batch 1/2; no empirical values in proofs.
Lease: qou-yt3w held by this session until 2026-11-29 19:45Z.


## Checkpoint 2026-11-29 16:00Z: owner chose to run batches 2 and 3 now (card).
Dispatch: Do bean qou-919i on branch claude/narrative-proof-nonproofs-2026-11-29 of repo litlfred/qou. / Do bean qou-7oyv on branch claude/narrative-proof-lean-align-2026-11-29 of repo litlfred/qou.
Excluded: lake build (evicts cache), Lean in batch 2, proof .md in batch 3. Lease: both held by session_01Qmmkt7CWw3hexY4H7eEsjK to 22:00Z.


## Checkpoint 2026-11-29 16:40Z: first pass complete. Merged #10349 voice, #10356 maths, #10358 non-proofs, #10361 Lean alignment; sci #252 rule. Open: owner items in qou-yj9l (104 total). No leases held.

2026-11-29: owner-items pass merged in #10370 (68 salvaged, 24 restated, 7 left for rulings, 1 retired, 1 conjecture, 3 not-an-issue); 46 follow-up beans filed as children.


## Claim 2026-12-19T14:45Z
Holder: thread "Drain citation and exposition beans" (session_0151ZZJyjnZMK9NuavehPVTU), on swarm-manager assignment. Fresh scan 2026-12-19: 1022 provables, 618 with no proof block (of:) and no Proof marker in the .md (mass-theory 184, quantum-observable-universes 58, mass-endomorphism 56, ...). Working a small chapter batch first; explanatory proofs only, no measured values.


## Re-measure 2026-12-19T15:20Z
Missing-proof gap drained: of 1022 provables, 1021 have a proof block (linked by of:, by uses[], or <name>-proof.ts) or an inline Proof; the 1 left, prop:coend-ribbon-functional, is a cited result (provedIn majid1995), which the three-forms rule allows. Remaining work in this epic is in its open children (skf0 sketches, being worked; GAP/Lean beans).



Also tracks GitHub issue https://github.com/litlfred/qou/issues/13080 (#13080: Back the QOU chapter's narrative proofs with Lean), linked 2026-12-22 when the owner chose "File all of them".



Also tracks GitHub issue https://github.com/litlfred/qou/issues/13064 (#13064: Back group-1 chapters' narrative proofs with non-vacuous Lean), linked 2026-12-22 when the owner chose "File all of them".



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12907 (#12907: Narrative proofs: nuclear-interactions, predicted-spectra, mass-binding appendix, molecular-construction), linked 2026-12-22 when the owner chose "File all of them".



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12899 (#12899: Narrative proofs: fill missing and fix failed-QA proofs in the foundations chapters (group D)), linked 2026-12-22 when the owner chose "File all of them".



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12896 (#12896: Narrative proofs: fill missing and fix failed-QA proofs in the physics chapters (group E)), linked 2026-12-22 when the owner chose "File all of them".



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12894 (#12894: Write the missing narrative proofs in braids-and-knots (19 results)), linked 2026-12-22 when the owner chose "File all of them".
