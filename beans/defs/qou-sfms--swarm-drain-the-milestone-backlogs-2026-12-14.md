---
# qou-sfms
$schema: bean/1.0.0
title: 'Swarm: drain the milestone backlogs (2026-12-14)'
status: completed
type: task
priority: high
tags:
    - swarm
    - swarm-management
created_at: 2026-12-14T23:34:08Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-swrm
---

Swarm work item (handover document) for the milestone-backlog drain. Rule: parent milestone qou-swrm.

**Goal.** Owner, 2026-12-14 23:29Z, verbatim: "drain mileston backlogs on idle siblgins". Drain the open beans of the work-plan milestones (qou has no GitHub milestones; the milestones are beans) in independent batches, a few sibling threads at a time.

**Manager.** Project thread "Drain the milestone backlogs" (cmsg_01H9cBvdoT3vcjHkS7QAyTqgVkh4ZA2HvbC864iCrTACty). Merge steward: thread "Take over the swarm from the handover". Peer: qou-ho13 (project swarm).

**Left out (already covered).** Beans cited by any of the 250 open PRs (84); beans on today's active topics (ACCURACY rebuild, α-step slope #14466, c_fcc, shell well depth, lattice stiffness, narrative block reorder); UI milestone qou-ufju (thread "Polish the site and paper presentation"); in-progress beans (claimed).

**Baseline 2026-12-14 23:45Z** (open = todo/open/in-progress/draft, non-milestone, by milestone ancestor): Compute & accuracy 576; no milestone 576; Open conjectures 356; Stability 218; Lean/Mathlib 211; Exposition 211; Physics scope 175; SM closure 59; Constructive/divided-power 27; N-table 22; Fix mass formula 20; exact forms 12; tiny Transcendental 12; UI 8; Spec(Z) 8; Gist triage 8; Forces table 7; Swarm 1.

**Batches** (lists in /mnt/project-files/milestone-drain-2026-12-14/):
- A compute-accuracy (530 free todo)
- B conjectures-lean (526)
- C exposition-physics-unfiled (734, 346 of them with no milestone)
- D stability-small (186)
- E strangler-massformula (54, all math)

**Sibling rules.** Run qou setup first. Bean reconciliation first: a bean whose work is on main or in a merged PR is completed with the evidence; a superseded one is scrapped with a note naming what superseded it (never deleted). Non-math chores (tooling, docs, figures, checks) open PRs without asking; any math PR is offered to the owner on a card first. Issue per PR. No fitting; no measured values in formal proofs; axioms never mention O_q(SU2) or q; exact arithmetic only. Ready heads go to the merge steward.

## Log
- 2026-12-14 23:45Z created; batches computed.

- 2026-12-14 23:35Z wave 1 started: A cmsg_01H9cBvdoT3vcjHkS7QAyTqg6tKj6nz4jbxST43avuJLdy, C cmsg_01H9cBvdoT3vcjHkS7QAyTqgXVD9VhVXMz5YKFphAU5uPt, D cmsg_01H9cBvdoT3vcjHkS7QAyTqgWKRdyFKcwcKM6hWNgmjs99. Wave 2 (B, E) held until one finishes.

- 2026-12-14 23:39Z wave 2 started on owner's "work": B cmsg_01H9cBvdoT3vcjHkS7QAyTqgQYpUn9sZyy4NmmB9BuGWLf, E cmsg_01H9cBvdoT3vcjHkS7QAyTqgE5TdKRdvftBerw3txAmnvW.

• 2026-12-14 23:55Z batch C (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgXVD9VhVXMz5YKFphAU5uPt): filed all 346 unfiled beans. 13 unfiled epics re-parented (7 result-completeness drains → qou-lpep; qou-pcit, qou-d61a → qou-rtxm; qou-asep → b9cj; qou-lcdm → qou-0uga; qou-n72n → qou-sdx0; qou-7xl8 → qou-mfx1) and 162 loose beans put under the nearest open epic or milestone. Result by milestone: Exposition 127, Lean/Mathlib 105, Open conjectures 69, Compute 18, Physics 14, Stability 7, exact forms 3, SM closure 1, tiny Transcendental 1, N-table 1. Map: /mnt/project-files/milestone-drain-2026-12-14/batch-C-filing-map.tsv. Reconcile next.


- 2026-12-14 23:58Z batch B (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgQYpUn9sZyy4NmmB9BuGWLf) reconcile pass 1: 526 beans checked against main and 11,469 merged PRs (PR-text scan for every bean id, then by-hand check of the 76 beans with merged-PR evidence newer than their last note). Completed 10 with evidence: qou-7028, qou-tlgn, qou-styr, qou-ga7i, qou-bt3u, qou-86d0, qou-efxy, qou-uinl, qou-ulfe, qou-pu8v. Scrapped 0 (the 'superseded' hits are the 2026-11-20 batch-PR triage, not the beans). Still todo/open 516. Left open on purpose: qou-img9/csgy/oyty (issue #12956 open), qou-o3so (main theorem differs from the titled statement: owner call); the rest name open items in their own bodies. PRs 0, cards 0.


- 2026-12-15 00:55Z batch A (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqg6tKj6nz4jbxST43avuJLdy): 21 reconciled so far (13 completed, 8 scrapped as superseded; evidence in each bean), 509 still todo. PRs 0, cards 0. Finding: 26 batch-A beans wait on the gamma-gamma nucleon word / bond letter (PR #7876 closed unmerged; owner bond-letter decision qou-tjsm open); 7 cited-sorry 'PROVE(lean)' beans were already superseded by in-file restatements.


- 2026-12-14 23:50Z batch B final: before 526 open (513 todo + 13 open); after 514 open, 12 completed (the 10 in the earlier batch-B line + qou-w1tz wiring verified on main, qou-xuic literature check: the e₂ residue is not in Gorbounov–Talalaev 2019 or Bychkov–Kazakov–Talalaev 2021), 0 scrapped. qou-vyij handed to thread 'Validate the Lean build and slim its site HTML'. PRs 0, cards 0. Not attempted: qou-8s7o (57-axiom External bucket re-check, large), qou-si72; the rest of the batch is Lean/math work that needs an owner card per item. (The earlier batch-B line stamped 23:58Z was written at 23:46Z.)
- 2026-12-14 batch D (thread 'Drain the stability backlog chores'), first pass: 186 todo at start. Closed on evidence 5 (ommr, j50l, qphb, bes8, bs8k); scrapped as superseded 1 (q1tk); claimed 1 (ldcp, in PR #14483); re-measured and left open 2 (a3l1, trt3). PR #14483 (issue #14478): Lean direct-build search path + producer Tool list regen, tooling only. 120 of the 186 are math (witness, Lean, compute) and stay todo unless the owner asks. The 33 migration stories (CONTENT/REST/TOOLS/LEANNODES/SKILLS2/TARGET) were found owner-gated on 2026-11-21 and are unchanged.

• 2026-12-15 00:20Z batch C reconcile pass done (scope now unfiled 346 + Exposition 196 = 542 rows; Physics and SM closure rows handed to thread 'Reconcile conjecture and Lean foundation beans' at its request). Before: 542 todo. After: 57 completed with evidence, 9 scrapped as duplicates, 476 todo (410 math, 66 non-math). Main evidence: 40 result-completeness agreement beans whose blocks now carry a fresh independent pass (result-completeness-ratchet.py reports 14 findings corpus-wide, none of them these blocks); 5 conjectures promoted to propositions with Lean; 5 citation/remark beans now cited; W14 voice waves 2 and 5 at zero L1-L3; gaps fixed on main (A3 measured literals retired, EDM bound removed, rank-5 rfl replaced). Also from the handed-off rows before the split: 3 completed, 1 scrapped. No PRs opened yet; no cards pending.


- 2026-12-15 01:30Z batch A: 26 reconciled (18 completed, 8 scrapped as superseded; evidence in each bean), 504 todo. 22 beans now blocked-by qou-tjsm (bond letter). Nonmath rows handed to thread 'Drain the stability backlog chores' (the nonmath rows already closed here were listed to them). PRs 0, cards 0.
- 2026-12-14 batch D owner cards (DRAFTS, not posted; for the manager to put to the owner with the other batches). Files in /mnt/project-files/milestone-drain-2026-12-14/batch-D-cards/ (card-*.json pass scripts/check-decision-card.py; card-*-prose.md is the prose mirror; theme-*.tsv lists the beans). (W) 60 witness and compute integrity beans: recommend A, fix the checks and guards now as tooling PRs, re-run computations only after the ACCURACY rebuild, on a later card. (L) 51 Lean and new-math beans (Gist, Spec(Z), Forces table, 13 issue mirrors, Lean hygiene): recommend A, hand to batch B, which asks per math PR. (C) 33 migration stories + 9 tracker beans: recommend A, re-check each against today's main, close what is overtaken with evidence, bring back a short list.


- 2026-12-14 23:53Z batch-B thread, physics/SM rows + chore + cards: Physics scope (qou-0uga) and SM closure (qou-htfv) rows of batch C: 192 rows, 188 todo (C had closed 4). All 188 checked against main and merged PRs; 35 with merged-PR evidence newer than their last note read by hand; none finished on main, 0 completed, 0 scrapped (the 15 beans C filed into qou-0uga/qou-4iop stay with C). Chore qou-8s7o completed: 0 live `axiom` declarations in any folio Lean file on main bef0c2941 (comment-aware scan with a positive control). Theme cards for batch B math (drafts, NOT posted to the owner; manager decides): /mnt/project-files/milestone-drain-2026-12-14/batch-B-theme-cards.md. Recommended order: (1) Hecke foundation over a general ring: Murphy spanning 3.14, basis theorem, close #12956 (qou-phir, 4lft, img9, csgy, oyty, ltwg, t5wl, mhx0, tqab, k5jt, 0fmb); (2) unconditional Vol(4₁)/Vol(5₂) via the Poincaré polyhedron input for the two explicit domains (qou-5gai, 8mtd, b84o, w3eg, ct0m, p494, sd8y, 1vu3, w61k); (3) conjecture carriers as typed statements, one PR per wave (qou-hprp, k7ra, k7rb, 27ys, cj01-cj07, ewc4, n2un, fpjy). Batch B totals unchanged: 514 open.
- 2026-12-14 batch A non-math rows (thread 'Drain the stability backlog chores'): 72 rows, 16 already reconciled by the A thread, 56 checked here. Closed on evidence 1 (qou-cdh4); re-measured and left open 1 (qou-eg4l: named site fixed by adb97b5d36, one print-only site left in markov_substrate_realizer.py:306). The other 54 are tagged non-math by title keyword but each would move a witness number, a Lean statement or a published value (2H attacks, q0 anchor migration, convention-D migration, float64 ratchets, EM linking); left todo for the A thread / card W. No PR: no batch A row is a chore that changes no number.

- 2026-12-14 23:59Z manager: owner tapped Poincaré input (ownership question now with owner: hyperbolic-library plan #14409 holds H5/H6) and typed-Prop carriers (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgW1mwwdggZsJE93dbdKhxGB). Hecke card withdrawn (#14416 merged Murphy basis); re-scoped card 1 (sl3 faithfulness + #12956) to owner. D cards W/C taken as manager calls (option A, no content change); L queued.

- 2026-12-15 00:30Z batch E (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgE5TdKRdvftBerw3txAmnvW): 54 todo at start. Completed 8 with evidence (wb9b, 4r7y, nt08, d2cu, 8ont, lwoj, 38vi, nt10); scrapped 0; progress notes on kpja, djv9; ewqp in-progress. PR #14492 (half-power ratchet, tooling) handed to the merge steward at f663347bf. Cards pending: 0. Now: qou-sprt exact certificate.
- 2026-12-15 manager took option A on cards W and C (no owner card needed; L routed to batch B). W: PR #14494 (issue #14491) adds the tautological-assertion ratchet (blocking at 38) and runs the vacuous-green audit (advisory; 65 new) from precision-gates; qou-26f2, qou-srvu claimed; re-runs held until the ACCURACY rebuild lands. C: 42 re-checked at main bef0c2941d, 2 closed on evidence (qou-67v7, qou-vjyz); short list at /mnt/project-files/milestone-drain-2026-12-14/batch-D-cards/theme-C-short-list.md (9 real and unstarted, 1 overtaken in part needing a view (qou-6q4e :val), 20 still owner-gated, 9 tracker/platform).

- 2026-12-15 00:08Z heartbeat: open beans 2507 → 2381 (−126). No-milestone 576 → 137 (filed by C). A 27 closed + bond-letter ruling PR; C 57 closed, 9 scrapped, PR #14489; D PRs #14483, #14494; E 8 closed, PR #14492; B sl3 faithfulness (owner-approved) in progress; carriers thread running.

- 2026-12-15 01:15Z batch E report 2: completed 8, scrapped 0, in-progress 2 (ewqp: PR #14492 with the steward; sprt: certified on branch claude/sprt-exact-optimal-partition-2026-12-15 @ 33c1350e1d5, card pending: T and ³He share one optimal partition), notes on kpja, djv9, jkyz. Still todo 44: all research math (tnz* drains, sdx7/8/10 drains, nk50–54, kpja/djv9/s1gi, Constructive items) or waiting on an owner pick (134z, qstp, sbpl, hvis). Cards pending: 1 (sprt).
- 2026-12-15 still-wanted migration stories (manager ask): of the 9, two are tooling that moves nothing. T4 qou-tzeg is PR #14501 (issue #14497, report-only no-orphan-lean, 13 orphans). S14 qou-9iab is held: it depends on S12 (owner-gated). The other six would move generated files off main (C4 6ccl, T8 l5j4, S-REST-7 kt03, S-REST-6 pasb, T13 6u3n, S15 36aa), and the bin rule needs owner consent for that; 8tlx's remaining steps need the owner. Draft grouped card (29 items; recommend A: move files to branch stores checked byte for byte, keep :val, re-check the 22 ruling stories): /mnt/project-files/milestone-drain-2026-12-14/batch-D-cards/card-M-migration-rest.json (+ -prose.md, -tap.txt), passes check-decision-card.py. Not posted.
- 2026-12-15 batch D: #14483 merged, so qou-ldcp is completed. qou-7zff is closed on evidence (fix and guard on main via ca6b5d6dd9). I found no more witness-theme check fixes that move no number and are small. A witness-path collision detector for qou-s5ik needs analysis of where each producer writes, because a static template match mixes reads with writes and gives 82 false groups, so it is left for later. Open heads with the steward: #14494, #14501. Thread idle, waiting for the card M answer.
- 2026-12-15 batch D: card M moves: #14504 (S-REST-7), #14509 (C4 part 1). Scrapped overtaken 1yul, 72py. T8 blocked on platform script-sweep; T13/S15/S-REST-6 need owner. List: /mnt/project-files/milestone-drain-2026-12-14/batch-D-cards/card-M-followup.md

- 2026-12-15 00:40Z (relayed for the carriers thread): on main 592a0a9, lean-overclaim-audit.py finds 1 live contentless carrier (HigherStrandCharacterBifurcation) and 9 empty carriers, down from 39 for qou-hprp. Wave C1: PR #14498 (issue #14496) ready, head d8885b267 with the steward; 7 carriers stated on corpus objects, 8 recorded with the object that must exist first. Cards pending 0. Next wave C2.

- 2026-12-15 00:55Z heartbeat 2: open beans 2507 → 2375 (−132). Merged from the drain: #14483, #14489, #14492, #14494, #14499, #14500, #14501, #14504, #14508, #14509. Open: #14498 (carriers C1), #14505 (sl3 faithfulness), #14506 (Poincaré P1+P2, hyperbolic library), #14511, #14512. Card R posted to owner.

- 2026-12-15 01:18Z (relayed for the carriers thread): wave C2 PR #14517 (issue #14516, head 5096a1748) with the steward; 3 carriers typed with witnesses (surreal limit transfer at ℝ*, classical-limit-stpart on ℝ[q], trilog orbit-sum on clausenCos3/ζ(3) still open); dilog-archimedean-limit already typed; 8 blocked on missing objects (docs/audits/2026-12-15-typed-carriers-wave-c2.md). Next wave C3.
- 2026-12-15T01:40Z figures sibling (thread "Draw the nine paper figures"): owner tapped "Draw all nine, insert after preview" (01:25:47Z). Claimed qou-v3bp, tuig, 96jx, sptw, 9gxz, 2foe, hmv1, ds3f, o0lc (in-progress). Plan: need + spec.mustShow per figure first, then a simulator snapshot each, previews to the owner; nothing inserted into the paper without per-figure approval. o0lc overlaps open PR #14290 (ideal tetrahedron generator).



## 2026-12-15 02:10Z — batch A theme pass (thread 'Derive the nucleon bond size', session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua)
Theme cards drafted in /mnt/project-files/milestone-drain-2026-12-14/batch-A-cards/ (bond 15, convC 23, lean 36); option A taken as a manager call.
- bond (15): re-checked against the 2026-12-14 V(2)³ ruling and PR 14511. 0 closed (each still has open items, or concerns the single-crossing letter that production binding still uses); 15 noted.
- convC (23): re-measured on main a9aa42ae43: 18 actionable producer sites, 2 convention-C witnesses, 51 C-sqrtvar value sites. qou-m7py completed (gram.rs TR_M[5] fixed on main). Residue tracked on qou-wgta; 21 others noted.
- lean (36): in progress. qou-59x9 completed (BoxContent.lean now has 10 sorry-free theorems, standard axioms). qou-tknh not done on main (bare_mass_invariance still at predicted-spectra/antiparticle-crossing-reversal.lean:82).
Batch A from this thread so far: 29 status changes (20 completed, 8 scrapped, plus qou-tjsm completed).
- 2026-12-15T02:30Z figures sibling: draft PRs #14531 (v3bp q-triangle orbit), #14539 (hmv1 parallel transport, owner chose hyperbolic-triangle construction), #14541 (ds3f double slit; finding: w_q = q²λL/a vs β_q gives q). All exact simulator snapshots with sympy mirrors, not inserted; insertion cards pending. Owner also chose: 96jx compute a true branch point; 9gxz e_q at q = 3/2; 2foe labelled schematic. o0lc: figure already approved 2026-12-14 in open PR #14290. Still todo: tuig, 9gxz, 2foe, 96jx, sptw.

- 2026-12-15 02:00Z (relayed for the carriers thread): waves C3–C7 with the steward, one PR per wave (#14520, #14526, #14532, #14542, #14546). Typed: double-magic delta-i bound (refuted at He-4). Other C3–C7 carriers have their missing object recorded in docs/audits/2026-12-15-typed-carriers-wave-c3..c7.md (Gröbner–Shirshov filtration on H_n(q), opaque constants, caller algebras, measured comparisons → probes only). Next: residual beans (hprp leftovers, k7ra, k7rb, 27ys, ewc4, n2un, fpjy). Manager: owner settled L4 (repoint 13), L6 (recycle 7, keep 6), C5 (park both), N53 cap dropped, citations ×10, q-log/q-heat Lean, figures after preview.

## 2026-12-15 03:55Z — batch D, card L returned (51 beans)
Reconciled: 3 completed (e9hg, ldcp earlier; iqjk today). Tooling PR #14562 (qou-1ccx). Three theme cards drafted, unposted, checker clean: L-A vacuous Lean (30), L-B Gist + Spec(Z) (14), L-C issue mirrors (11). Ledger: /mnt/project-files/milestone-drain-2026-12-14/batch-D-cards/theme-L-reconcile.md.

- 2026-12-15 02:27Z heartbeat 3: open beans 2507 → 2349 (−158: 135 completed, 25 scrapped). Siblings active: A (bond/convC/lean reconcile), C (citations PR, q-log/q-heat Lean), D (LC issue check, LB ingests, PR #14562), E (N53 cap drop, card E2 pending), carriers (residuals), figures thread. Owner card pending: LA (vacuous Lean), E2 (chart).
- 2026-12-15T02:35Z figures sibling: all eight drawable figures now have draft PRs with exact simulators and sympy mirrors: #14531 v3bp, #14539 hmv1 (inserted, owner yes; handed to steward), #14541 ds3f (inserted, owner yes; handed to steward), #14548 tuig, #14550 9gxz, #14558 2foe, #14564 96jx (branch point computed: an edge midpoint, Delta(z) = -(16z^6+24z^5+35z^4+50z^3+35z^2+24z+16)), #14566 sptw (sigma_0^2 Hopf link, schematic base). Insertion cards pending for v3bp, tuig, 9gxz, 2foe, 96jx, sptw. o0lc waits on PR #14290.

- 2026-12-15 04:30Z closing: open beans 2507 → 2338 (146 completed, 25 scrapped). Table: /mnt/project-files/milestone-drain-2026-12-14/RESULT.md. All siblings done or owner-gated. Pending owner cards (LA, E2, oq5r descent, q re-point) are in the manager thread; figure previews in thread 'Draw the nine paper figures'.

## 2026-12-15 06:25Z batch D log (after completion)

- #14573 (q re-point) merged; q0lp completed.
- Vacuous Lean batch 1: PR #14575 handed to the steward (head c28f8be13fb4). Batches 2–4 (gydc's 27 projections) continue under owner card "Fix all 30 in batches now".
- 2026-12-15T05:20Z figures sibling: 8 of 9 figure beans completed and merged (v3bp 14531, hmv1 14539, ds3f 14541, tuig 14548, 9gxz 14550, 2foe 14558 site only, 96jx 14564, sptw 14566). o0lc remains in-progress: its generator is in open PR #14290; insertion needs that PR merged and the owner's go.

- 2026-12-15 11:58Z round 2 reopened (owner 11:51Z "drain milestone back log with idle siblings", 11:52Z "tell siblings to keep workign"). 1,859 free todo beans in 12 batches: /mnt/project-files/milestone-drain-2026-12-15/. Manager takes conjectures-transcendental (410).

- 2026-12-15 12:00Z round 2: 11 siblings tasked; owner tapped 'Yes, finish all four' (carriers thread: hprp/ffwk/7yj0/vkv7) and 'Staff it now' (new thread 'Work the resurgence and alien-calculus lane'); dilog/volume beans routed to the hyperbolic library thread.

## 2026-12-15 12:30Z — batch massformula-ntable-exact (https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Reconciled 29 un-noted rows. Completed as done on main: qou-qyks (cf513baa73), qou-7k0l (0e8cc5b302), qou-ugh9 (cc71868e17). nk50 progress noted (negative probe 58892d6257). No non-math chores remain (sdx7/8/10 are strangler umbrellas, left open). Three theme cards, checker-clean and unposted: /mnt/project-files/milestone-drain-2026-12-15/batch-massformula-ntable-exact-cards/ (T1 nuclear named choices, T2 mass-functional structure, T3 QED and colour). Rest owner-gated.



## 2026-12-15 12:40Z — SM-closure batch (thread "Derive the α-step shell term from the trace")
All 34 reconciled with dated notes. Completed: qou-1j51 (C1 theorem sectorDecay_isWeightTrace, N33 retired), qou-qaq2 (eightfold row now agrees with N5). Located: qou-8nat. No non-math chores. 31 open, owner-gated, on 3 cards in /mnt/project-files/milestone-drain-2026-12-15/sm-closure-cards/ (T1 labels, T2 free SM factors, T3 structural gaps); checker clean, unposted.

## 2026-12-15 — physics-scope batch (168), thread "Probe O_h splitting of shell closures"
Reconciled on main 1292118838: 8 completed with evidence (qou-uq5x, qou-buxs, qou-lsp9, qou-j6lf, qou-wt0l, qou-ultb, qou-plck, qou-0r9y). No non-math chore doable without an owner call (qou-ghwy is a 1,086-line producer rewrite, left open with reason). 160 math beans in three themes; cards unposted and checker-clean in /mnt/project-files/milestone-drain-2026-12-15/batch-physics-scope-cards/ (themes.md lists every bean).



## 2026-12-15T12:04Z — lean-foundations batch (274), progress
Reconciling against main 129211883 by block lean.ref resolution and commits naming each bean. Closed qou-2u26 (all 57 refs resolve; one dropped by owner card #13207). Re-measured qou-kfcl (38 → 27 duplicate FQNs; R_q collision gone). Chore PR folio-assistant-sci #305 for qou-hbox (false lean-docstring-honesty fail). Continuing.

## 2026-12-15 — dilog/volume families mapped to the hyperbolic library (thread "Build a hyperbolic 3-space library in Lean")
81 open beans (qou-r9ih 42, qou-n4nr 33, qou-yvgk 3, qou-tnz6/7/8 3). Closed as overtaken: 0 (no library milestone has merged yet; P1-P4 are PRs #14506, #14569, #14576, #14587). Mapped with a note: 6 (qou-cfxs P5-partial, qou-2szo P5-input, qou-tnz6 P5-family, qou-r75d P5-generalisation, qou-v57s P3-related, qou-r111 library-adjacent). Out of library scope, left as is: 75 (dilogarithm, Bloch group, quantum dilog, asymptotics). No new math. Table: /mnt/project-files/milestone-drain-2026-12-15/library-map-conjectures.tsv

## 2026-12-15 12:25Z — batch lattice-shell (thread "Probe lattice stiffness and anisotropy")
Reconciled 30 un-noted rows against main 129211883: none completed or superseded on evidence (old batch PRs closed unmerged, models still on main); a dated note and a theme are on each. Themes: C Coulomb radius and shape (8), B bond saturation and surface (12), G geometry and owner calls (8), chores q5pf and 9gj9. Next: q5pf sampled audit (chore PR), then theme cards for the manager.

12:40Z: q5pf done as audit PR #14598 (issue #14597): 40-site sample, D 13 / R 16 / L 11; CODATA-2018 alpha typed in 62 files. Lattice probe PR #14459 now carries the closed-form Wulff-limit comparison.

12:10Z lean-foundations batch: 3 theme cards saved unposted (check clean) in milestone-drain-2026-12-15/batch-lean-foundations-cards; manager messaged. 4 beans completed, 2 noted. Chore PR: folio-assistant-sci #305. PR #14465 handed to merge steward.

2026-12-15 round 2, Exposition batch (thread File and reconcile unfiled and exposition beans): all 237 un-noted rows were reconciled in round 1; z2pd, xbs1, lyni now completed on fresh evidence. PR #14603 (dangling Lean refs, x78p) handed to the steward.

## 2026-12-15 12:45Z — resurgence lane (thread "Work the resurgence and alien-calculus lane")

Scope: qou-frzo's 30 todo children + qou-tr5s, qou-gfsr, qou-28qh, qou-134z. qou-3qla done as docs PR #14606 (issue #14605): 45 banners re-checked under D (14 superseded both frames, 20 knot results stand, 7 not ladder-dependent, 4 stay C-conditional). 33 beans reconciled: none completed or superseded on main; 25 carried progress notes citing batch PRs closed unmerged (#8191-#8240, #8531), now flagged. Theme cards R1 (C1 operator), R2 (knot-side Stokes/DT/Habiro), R3 (infrastructure, re-homing, closing) next.

## 2026-12-15 12:30Z — hyperbolic-volume infra lane (9 beans) mapped by the library thread
Folded: qou-5gai (P1-P5), qou-7y3g (P5). Partly: qou-ct0m. Adjacent: qou-sd8y. Out of scope with notes: qou-brt1, qou-eao2, qou-c6tz, hhl9, qou-9vx1. Closed: 0 (no milestone merged yet).



## 2026-12-15 — batch compute-binding (round 2) done
4 completed with evidence (8pt8, jm0v, fcep, rnv9); 6 new rows noted. Chore PRs #14590 (eg4l), #14595 (tqfm), #14611 (cuur b), all with the steward. 3f7a re-measured and noted. Cards (unposted, checker clean): /mnt/project-files/milestone-drain-2026-12-15/batch-compute-binding-cards/ (bond, convC) + SUMMARY.md.

12:35Z lean-foundations: 8 honesty beans closed after a re-measure on main (0 axioms, 0 sorry): 4zu7, i6bn, p68e, i6cn, y7ea, 5po6, ch3j, zatj. PR #14465 has main merged in, gates pass, handed to the steward. Card 2 A: the Hecke migration plan is on draft PR #14616 (issue #14614).

## 2026-12-15 12:25Z — resurgence lane cards posted
Docs PR #14606 handed to the merge steward (head 57d1112531). Cards R1 (C1 operator), R2 (knot-side Stokes/Habiro), R3 (leftovers) posted to the owner in thread "Work the resurgence and alien-calculus lane"; files in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/. Hyperbolic library thread told about qou-gfsr and qou-h7yk.
- 2026-12-15T12:40Z figures batch (thread "Draw the nine paper figures"): q3em → PR #14593 (steward), i229 tool repair → PR #14621 (steward), k8q6 and hfv5 completed with evidence, 22 other rows noted; math theme cards next.

## 2026-12-15 12:30Z — muon-q0 migration lane (thread "Migrate muon-q0 records to the proton anchor")
Claimed qou-1c4y, qou-bypn, qou-9ugp under card R "Everything, including migrations". Live count on main 088284e8f: 206 witnesses hold a muon-valued anchor key (not ~840); 121 also hold proton. Next: classification, then directory tranches. Overlap with the ACCURACY rebuild thread will be coordinated before any shared file is touched.

## 2026-12-15 12:55Z — conjectures slice (qou-tpzf 36 + b9cj direct 126; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured all 162 against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z. None plainly done or superseded (tbmr landed in #6898 but awaits a lean-direct check; four cited de-vacuify PRs were closed unmerged; tmdb and w61k labels renamed). Dated note and theme on every bean. Cards G1 (Bring graph theory), G2 (settle or narrow 71), G3 (route 33 volume beans, park 22) in conjectures-cards/, checker-clean, unposted. Also: N51/N54 production adoption staged (issue #14615) and type-B convention pushed, both waiting on owner cards in this thread.

- 2026-12-15 13:10Z thread "Find a braid word per chiral fermion" (option B, electroweak card): Todorov–Drenska 1805.06739 ingested (PR #14633, issue #14631; Y is eq. 5.3). Preregistered probe on branch claude/braid-word-per-chiral-fermion-2026-12-15 (audit docs/audits/2026-12-15-braid-word-per-chiral-fermion.md), R1–R7 all hold: under the named choice word = half twist Δ_k, Δ_k carries every right-handed state and every left-handed weak singlet of Λ(V ⊕ W*), and no left-handed weak doublet (Q_L, L_L); the ruled electron Δ₃ is e⁻_R; the ruled neutrino σ₁ ∈ B₂ gets Y ∈ {1, −2/3}, never 0. Math PR offered to the owner on a card; not opened.

## 2026-12-15 12:40Z — G3 hand-off (32 hyperbolic-volume beans under b9cj) mapped by the library thread
Folded into P5: qou-w3eg, qou-8mtd, qou-1vu3 (partly), qou-w61k. Adjacent: m015. Out of scope with notes: 27. Closed: 0 (no milestone merged yet).

2026-12-15 lane riemann-surfaces-bring (thread "Build Riemann-surface and Bring Lean layer"): qou-bqt0 (a) Aut(S5) inner proved, PR #14642 handed to the merge steward.

## 2026-12-15 12:50Z — LG stub-upgrade lane (thread "Upgrade stub Lean files chapter by chapter")
LG-1..LG-8 (qou-lg01..08) and epic qou-lg99 closed on owner tap: re-measured on main 088284e8f, the 351 November stubs are drained (vacuity audit: 15 candidates corpus-wide; ~12 proved-block leftovers, mostly waiting on Hecke core or geometry). Next: Lean-only PR for Kelvin dispersion and the stale chapter-sibling mirrors; Toffoli transfer matrix needs an owner card.

- 2026-12-15 12:55Z part 2 (owner tap "Both: vacuum neutrino + split word"), S1–S8 all hold: every sector of Λ(V ⊕ W*) has the split word Δ_a ⊔ Δ_b; ruled electron Δ₃ and neutrino σ₁^{±1} (on 𝟙𝟙, the Fock vacuum) kept; weak doublet = one free V strand, independent of the generation winding; the half twist alone never carries Q_L, L_L even with 𝟙 strands. Point for the owner: the ruled neutrino is the weak-singlet one; ν_L shares e_L's word σ₁σ₂σ₁ ⊔ 1. Branch claude/braid-word-per-chiral-fermion-2026-12-15; PR card pending.
- 2026-12-15 13:15Z thread "Formalise the finite-algebra cited results" (T1-cited, option A "Finite algebra first"): qou-t2t6 → PR #14654 (H_3(q) ≅ K × End(K²) × K, ring-first, axioms clean). Split agreed with the Hecke-core thread: this lane takes qou-kaz0, 9k9a, kolg, nhd1, m9sh; Hecke core keeps qy9v, urho, hqpv, lby1. Module-level results (CG, Sym², Λ², spin labels) wait on an owner card (exact sl₂ layer vs character identities).

2026-12-15 photon-stopping-depth thread: T2 option A delivered as PR #14658 (head ea9f5514), handed to the merge steward; beans xs4g and 7t4v in-progress. T3 option A started (bean qou-80x0); asked the lattice-local-CLT thread for the Hecke core.

## 2026-12-15 12:50Z — knot-theory infra lane (13 beans), thread "Build knot-theory Lean layer"
Closed: qou-7lyl (its last stage #14230 had merged). PR #14656 (issue #14655): HOMFLY on braid classes from the Ocneanu trace, generic over braided Markov traces; advances qou-e6db (step 3 done, step 4 MFW wiring open), qou-dyij, 60iz. Handed to the merge steward. Next per owner card: mp3m / hkmt+bwrt / 963q+40n1. Not started: bwse, bwsc (cited/open research), qou-3exy (umbrella), qou-72du (locator checks).
2026-12-15 lane riemann-surfaces-bring: qou-a56g (b) orbit-stabiliser/Burnside counts proved, PR #14662 to the merge steward.

2026-12-15 13:35Z thread "File and reconcile unfiled and exposition beans": #14603 merged. With the steward: #14619 (card 4), #14629 (docstring), #14660 (card 2, q-logarithm definition). Starting card 3 (pvsb, ngrm, rn0v).

12:52Z lean-foundations / Hecke core (card 2 A): migration plan #14616 (draft); step 1 #14653 bin two zero-consumer presentations; step 2 #14640 typeAEquiv A≅C; step 3 #14671 Markov moves on C + IwahoriHeckeAPI binned. All gates pass, handed to steward. Card 3 honesty re-measure handed to thread 'Pinpoint outstanding decay, binding and mass errors' after 8 closes.

- 2026-12-15 12:57Z manager heartbeat (round 2): open beans 2507 → 2250 (round-1 close 2338; −88 in round 2 so far). Owner taps carried out since 12:10Z: cited results A, Hecke core A (+ siblings for Riemann/Bring, forms/contact, knots, LG stubs, finite-algebra cited, seven-Lean, muon→proton migration, chiral braid words), lattice-shell all three, exposition cards 1–4 A, T1b adopt both, type-B A, card R C, card M all three, honesty 3a B, decay T1a A, physics T1 A / T2 A (+B upstream hypercharge) / T3 A. Open owner cards: Bring graph G1, conjectures G2, Gist G, knots L2, shell-transition crossings.
- 2026-12-15 13:40Z thread "Formalise the finite-algebra cited results": qou-kaz0 → PR #14674 (Hoefsmit seminormal form as algebra map H_n(q) → End, ring-first). Handed to the merge steward with #14654.

12:55Z (lattice-shell batch): manager calls done. C1 A: site-sum Coulomb probe PR #14648 (issue #14646), wiring card drafted (batch-lattice-shell-cards/C1A-wiring-site-sum-coulomb.json, unposted). #14459 nonexact crossings fixed (head 85514cae2). C2 A: scrapped ooqh, 3wvl, w5tg, 2vut, i4pz (not in production import closure, not cited on main; evidence on each); rescoped fcn8, x0su, 3lsb, prjo, yczy (live on main). C3 A: mc6a completed (#11633), 9gj9 scrapped (convention-D audits). Starting B options: ygwv LP, Fock-Slater site-sum arm, surface theorem.

## 2026-12-15 12:40Z — SM-closure batch (thread "Derive the α-step shell term from the trace")
All 34 reconciled with dated notes. Completed: qou-1j51 (C1 theorem sectorDecay_isWeightTrace, N33 retired), qou-qaq2 (eightfold row now agrees with N5). Located: qou-8nat. No non-math chores. 31 open, owner-gated, on 3 cards in /mnt/project-files/milestone-drain-2026-12-15/sm-closure-cards/ (T1 labels, T2 free SM factors, T3 structural gaps); checker clean, unposted.

## 2026-12-15 progress (SM-closure batch, T3)
- T3: PR #14669 (head 908fcdf4b5cec497d32166ee5f0c8ee8aae0a50a) proves ColourBridge.q_eq_one_of_lie_ne_zero: one nonzero bracket forces q = 1 (ring-first core, sorry-free, strangler and KG clean). Issue #14638. Sent to merge steward.
- Restatement of the old class is on an owner card (keep both / retire / restate at q = 1); no statement changed.
Scope: qou-frzo's 30 todo children + qou-tr5s, qou-gfsr, qou-28qh, qou-134z. qou-3qla done as docs PR #14606 (issue #14605): 45 banners re-checked under D (14 superseded both frames, 20 knot results stand, 7 not ladder-dependent, 4 stay C-conditional). 33 beans reconciled: none completed or superseded on main; 25 carried progress notes citing batch PRs closed unmerged (#8191-#8240, #8531), now flagged. Theme cards R1 (C1 operator), R2 (knot-side Stokes/DT/Habiro), R3 (infrastructure, re-homing, closing) next.

## 2026-12-15 13:05Z — Lean infra lane 2, manifold-forms-contact (thread "Build manifold forms and contact Lean layer")
10 beans: jvua, vspi, 6ers, x7wk, pan0, tmeq, oilr, 533j, 3fxj, tx5g. qou-vspi manifold tranche done as PR #14681 (issue #14680), handed to the merge steward: Reeb vector (ring-first, MathlibExt), IsContactForm on manifolds, pullback invariance, ℝ³ example with Reeb = ∂_z. Split agreed with thread "Strengthen seven QOU-chapter Lean proofs": its contact projection (PR #14649, QOU.ContactProjection T2) is the base for x7wk, which stays in this lane. Next: x7wk, then jvua.
## 2026-12-15 12:30Z — muon-q0 migration lane (thread "Migrate muon-q0 records to the proton anchor")
Claimed qou-1c4y, qou-bypn, qou-9ugp under card R "Everything, including migrations". Live count on main 088284e8f: 206 witnesses hold a muon-valued anchor key (not ~840); 121 also hold proton. Next: classification, then directory tranches. Overlap with the ACCURACY rebuild thread will be coordinated before any shared file is touched.

## 2026-12-15 13:20Z — batch D round 2 log

Reconcile is done (139 notes). PR #14630 (precision-gates reds) is with the steward. Cards G, L2 and T went to the manager, and G and L2 were posted to the owner. T (tsd2) is built on branch, with the PR awaiting the owner's card. s5ik: the static guard prototype is too noisy, so it stays open (note on the bean).



## 2026-12-15 — compute-binding, manager option A on both cards, then chores
Bond: 7 scrapped with notes (19jc, c6gx, 5d6k, q7ga, 8r6b, 4g4a, kj4v), 8 re-scoped. ConvC: re-measured on main (18 actionable producer sites, 51 C-sqrtvar, 1+1 witnesses; unchanged from 2026-12-14); ju05 and 46ab folded into qou-wgta, 18 noted. Chores: gl58 → PR #14644; rj7d re-measured (729 fields/116 witnesses), owner call; f7af re-measured (254 fields/19 witnesses); ontj completed (no production compute uses the bad split) + PR #14675; zrbv noted (Lean infra); d2yx → PR #14696. All PRs with the steward.

## 2026-12-15 13:15Z progress (thread "Update ACCURACY with all conditionals and rebuild", batch accuracy-witness)
- PR #14665 δλ self-stale re-runs (kfeg: full-variance now FAILS its FR-lowers-variance assertion, owner finding; 1fhe reproduces).
- PR #14686 ACCURACY.md regen after train 191 (hash cells only).
- Card M (owner tap 13:02Z, all three): PR #14702 bf19 bar-odd wording + ruling row; PR #14712 9bei he_nu premise; v4ux nl84 HELD, card premise was wrong, follow-up card posted.
- PR #14714 coherent-collapse q0 re-pin (stale-q₀ group). term5_aK_audit and qbeta_h4_route_a_gate_probe exceed 20 min; six_term blocked on qou-imkb.
- Orphan stale-q₀ witnesses: readers check finds live code readers for several; not retiring blindly.
- 2026-12-15 14:20Z thread "Formalise the finite-algebra cited results": qou-1cyn → PR #14722 (Plancherel weights of H_n(q), n!-multiplied form). Three PRs with the merge steward: #14654, #14674, #14722.
- 2026-12-15 13:30Z card-1 'Strengthen seven weak Lean proofs' (thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgK8Tzxa9zeKL7VG7wxRxRB4): 3 of 7 already done on main (5bu4, 943y completed; 7a1y ring-first part done, Dolbeault proposition left todo for a card). PRs to merge steward: #14649 (dfkl, bs4b), #14667 (c3k0), #14677 (wlqv). KG + strangler clean; independent agreement reviews recorded.

## 2026-12-15 — Lane 2 (Lean infra) update, PR #14681 head ce00cdb20
- Done this lane: qou-x7wk completed; qou-vspi tranche (Reeb vector, contact forms on manifolds, pullback, ℝ³ example); qou-jvua tranche 3 (k-tensor bundle, C^n sections). Gates: strangler-ratchet-diff clean (14), KG-UPDATE PASS. Handed to merge steward.
- Not started, needs a large Mathlib build-out or owner input: qou-pan0 (spectral sequences absent from Mathlib), qou-533j (retirement needs owner consent), qou-3fxj / qou-tx5g (citation vs formalisation choice), qou-tmeq, qou-oilr, qou-6ers (research-size gaps). Left as todo, unclaimed.

## 2026-12-15 13:35Z — batch lattice-shell (thread "Probe lattice stiffness and anisotropy")
C3 B done: exact rational reading-3 LP lands, all three preregistered rules pass (PR #14707, qou-ygwv). C1 B done:
Fock-Slater site-sum arm scored (PR #14730, stacked on #14648, qou-pj0t): loses to arm_4 on B/Q_α/Q_β, mirrors
0.603 → 0.372 MeV; combined wiring card posted in the thread (rec. A: keep arm_4, re-derive bulk first). C2 B card
posted (rec. exact probe of arm_4's half-space surface energy first; #14626 already covers the plain missing-bond limit).

- 2026-12-15 13:29Z manager heartbeat (round 2): open beans 2507 → 2226 (round-1 close 2338; −112 in round 2). Policy from 13:08Z: siblings post owner cards in their own threads (sibling auto mode refuses relayed taps). Unposted: figures cards (3). New owner taps since 12:57Z: Hecke block migration A, gerbe→Čech A, LP stability A (result: not LP-stable for all q>1, fails at q=2, holds at 11/10).

13:30Z Hecke core: card 4 A (owner 13:01Z) block migration underway. Murphy basis #14718, reverse limit #14731, photon stopping depth done by photon thread in #14693. #14671 conflict fixed (head 1e67f9e210). Remaining blocks: Goldman-Iwahori group (3), Pres (1), Markov functional (2), hecke-mass-trace interface (1).

2026-12-15 13:48Z thread "File and reconcile unfiled and exposition beans": round 2 done. Merged: #14603, #14619 (card 4), #14629, #14660 (card 2), #14699 (card 3), #14733 (golden geometry, card 5 option A). Beans completed: 39ft, q0gn, dsvy, pvsb, ngrm, rn0v, etkh. New: qou-hfs0 (Lean class GradedMarkovTraceExistence still every-level; owner card needed). Card 1 moved to its own thread.

- 2026-12-15 14:00Z muon-q0 lane: PRs #14700, #14742, #14744, #14754 with the steward (27 producers moved to the proton pin, no verdict changed). Detail on qou-1c4y.
- 2026-12-15T14:45Z figures batch follow-up (thread "Draw the nine paper figures"): owner chose A on all three theme cards. Completed 6s8k, th6g, vnqx with evidence; Lean-gap ranking handed to the manager; docs PR #14750 (4x8r) with the steward; literature notes on hy54 and t7az; Lean PR for 1gkf + js8z (owner card "Do P1 and P2 as one Lean PR") being compiled.
- 2026-12-15 lane 1 (riemann-surfaces-bring, thread cmsg_01H9cBvdoT3vcjHkS7QAyTqgD3bPEeWtTiwYXjM4ta9Aro): further PRs to merge steward: #14709 (a56g item a, S5 code model + class distributions), #14726 (2eum step 1, Siegel over Module.End per owner card), #14757 (mq3p step 2, hyperelliptic one-point RR). All strangler clean, KG PASS.

- 2026-12-15 Hecke core (thread "Build Hecke cell modules through Wenzl"): step 1 cell modules → PR #14784 (issue #14782), handed to merge steward. Starting step 2 (highest weight).
- 2026-12-15 15:30Z: qou-re46 → PR #14789 (Sym²(V₁) ≅ V₀ ⊕ V₂ exact, new sl₂ layer MathlibExt/Sl2Modules). Ruling PR #14760 with steward.

- 2026-12-15T14:25Z (claude, thread "Migrate muon-q0 records to the proton anchor"): all six migration PRs merged (#14700, #14742, #14744, #14754, #14771, #14777). Census on main: 183 witnesses still hold a muon-valued anchor (206 at start). Remaining: labelled comparison/E1-E2 records, *-muon switch variants, ideal/anchor-defining records, docs/audits; producers failing on main and 6 orphan witnesses reported; float64 producers tracked in issue #14781 (owner card pending).

- 2026-12-15 14:30Z thread "Port the Hecke tower and Markov functional" (qou-img9 step 5): PR #14792 (issue #14774), head cae188b5c45c, with the steward. Markov trace, rules (2)–(5) and the knot factor carried to C (SchurWeyl.Hecke) along carrierEquiv; lean.ref of prop:markov-trace-hecke-functional and conj:knot-factor-frobenius-pairing repointed. No text changes. Gates: lean-direct clean, ratchet clean, KG PASS. Open for the owner: restating the generic-h tower rules on the C colimit would be a statement change (h = q − q⁻¹).
- 2026-12-15 18:00Z: qou-6fz0 → PR #14800 (Clebsch–Gordan for SU(2) exact, all spins, Sym²/Λ² parity), stacked on #14789.
- 2026-12-15 Hecke core: #14784 head 3521a7736 (adds Gram form + radical); step 2 ring-first → PR #14809 (issue #14808), both with merge steward. Next: HW_λ ≅ Murphy cell module, then Schur–Weyl, Wenzl.

2026-12-15 thread "Build Hecke cell modules through Wenzl": #14784 merged. Step 2b on PR #14817 (issue #14816): MurphyCellularGramRef.lean, ⟨x_λ,x_λ⟩ = P_λ(q). Step 2c on PR #14825 (issue #14824, stacked on #14817): MurphyCellularSandwich.lean, x_λ a x_λ ≡ κ·x_λ mod H^{>λ}, Graham–Lehrer action rule, and any H-submodule of S^λ holding x with ⟨y,x⟩ a unit is S^λ (Mathas 2.9, ring-first). Next: S^λ ≅ seminormal Specht at generic q.

- 2026-12-15: #14800 (Clebsch–Gordan) and #14805 (U_q ruling row) merged; spin labels in PR #14829 (qou-kd9k), with steward.

- 2026-12-15T15:40Z (claude, thread "Migrate muon-q0 records to the proton anchor"): owner said "fix" on the remaining-work card. PRs to the steward: #14813 (4 producers that failed on main: habiro_ladder_bridge, qbeta jackson probe, lr_hecke_character_probe, garside-irrep-qvalues), #14823 (closes #14781: 6 production float64 producers ported to exact arithmetic at the proton pin; the Jones-Markov atlas now uses the closed-form convention-D y_lambda, agreeing with tr_m_atomic_mpfr to 1e-69; 2 exploratory producers tiered), #14831 (muon duplicate of hecke-core-symbolic-migration to fsh-guts). Still blocked: build_six_term_substrate_model_b (qou-imkb), delta_n2_placeholder_audit (qou-s1yn), keystone plancherel-4count (qou-tekx, missing #2603 witness).
- 2026-12-15: qou-uh9e (Björner–Brenti 1.5.2) in PR #14837, with steward.
- 2026-12-15: closed stale beans qou-zeta (done in 8f52faea2) and qou-0eri (done under qou-wsyv).

- 2026-12-15 15:31Z manager heartbeat: open beans 2507 → 2194 (round 2: 2338 → 2194, −144). 4,914 completed / 427 scrapped overall. Table: /mnt/project-files/milestone-drain-2026-12-15/RESULT-round2-1530Z.md. Most lanes now owner-gated (cards in their own threads) or done.
- 2026-12-15T16:30Z round 3 (thread "Drain figure and chore backlogs"): filed 38 unfiled beans under milestones (7 more via their epics); round-3 notes on all 91 beans of slice 02 (re-measured 26f2, px38, 6irj); cards R3-A binding (33), R3-B keystone (14), R3-C witness/exactness drains (33) posted to the owner; 11 platform/content/Lean rows noted.
- 2026-12-15: qou-nhd1 in PR #14847, with steward.

## 2026-12-15 16:05Z — round 3 slice 03 log (thread "Drain the stability backlog chores")

53 of the 110 were already reconciled this morning. The other 57 now carry dated re-measure notes (ledger: r3-slice-03-work/reconcile-new57.tsv). None can be completed or scrapped on evidence. qou-srvu is down to 362 zero-assertion witnesses. qou-b7wd still fails on main. qou-fa1x is blocked cross-repo, and the Lean column is back in definition-index.md. Three cards (W witness readers, E prose sweeps, M Buchberger check) are posted in this thread; their files are in r3-slice-03-cards/. No direct non-math chore was found that this session can land.

- 2026-12-15 15:31Z manager heartbeat: open beans 2507 → 2194 (round 2: 2338 → 2194, −144). 4,914 completed / 427 scrapped overall. Table: /mnt/project-files/milestone-drain-2026-12-15/RESULT-round2-1530Z.md. Most lanes now owner-gated (cards in their own threads) or done.

## 2026-12-15 15:55Z — round 3 slice 00 (thread "Derive the binding slope across the α step")
91 beans re-measured on main 13a638a0c2; all still todo. One chore done: qou-y3x4's platform fix, folio-assistant-sci PR #307 / issue #306 (audit checks §3b-cond item 2 and configures Lean packages). The rest are mathematics; dated notes added and grouped on one owner card in that thread.
- 2026-12-15: qou-saiv in PR #14856, with steward (V⊗3; general n still open).


## 2026-12-15 16:10Z — round 3 slice 01 (thread "Probe lattice stiffness and anisotropy")
Completed with evidence: cdrf, epxx, 742w. PR #14854 (a9lv, Jones citation adjudication) with the steward. 94 math/content beans noted and grouped into three cards posted in the thread: Lean formalisation (13), precision hygiene (28), physics research (57 minus done). Earlier: #14459, #14598, #14648, #14707, #14730 merged.

- 2026-12-15 15:47Z round 3: slice 03 (stability thread) 57 noted, 3 cards in its thread; slice 04 (carriers thread) zdz5 PR #14852, hbox completed, rbib ORDER drift from #14633, 23-formalisation card in its thread. Lines: /mnt/project-files/milestone-drain-2026-12-15/slice-04/progress-2026-12-15.md

- 2026-12-15 17:45Z (thread "Drain figure and chore backlogs", round 3): R3-A binding 33 re-checked, qou-tcl2 completed (64c1332e1ca6), ranked handoff to 5 binding threads; R3-B keystone 14 re-checked, none answered, routed to resurgence + Bring threads; R3-C drains: px38 retired in PR #14869, 6 beans re-measured (q0dr 329→5 stale), 27 not re-measured. Files: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/{binding-handoff,keystone-handoff,drains-report}.md

- 2026-12-15 (riemann-surfaces-bring lane): #14806 and #14822 merged; #14893 (S₅-symmetric locus) sent to the merge steward at head 80e4339.

- 2026-12-15 16:28Z (slice 04, carriers thread, relayed by manager), PR #14904 with the steward:
  ## 2026-12-15 update (vacuous Lean fix)
  - qou-hqpv: Lean ref repointed to proved sum_dim_weight_eq_one. Statement-vs-Lean gap noted in the block. PR #14904 is with the steward.
  - qou-lby1: Lean ref repointed to new proved yLambdaRecipe_eq_ocneanuWeight. PR #14904.
  - qou-vs34: Lean ref repointed to new proved macdonald_hook_telescope_lattice. It covers the lattice X=Q^r; generic X stays cited. PR #14904.
  - The 8 with no Lean: owner said "add the large marhlib". Next is the general-n Hecke normal form for qou-4r3o/qou-dme6.

- 2026-12-15 16:51Z (slice 04, carriers thread, relayed), PR #14918:
  - qou-4r3o: the braid-level half is proved: `homflyTot_csum` (P(β#β′)=P(β)P(β′), for every Markov trace on a braided tower). connected-sum-multiplicativity's lean.ref is wired to it. PR #14918 is with the steward. The link-level statement stays cited.
  - qou-dme6: the split braid word `csum` is defined, and a status note added. The topological statement stays cited because no geometric link carrier exists yet. PR #14918.

## 2026-12-15 17:05Z — slice 01 log (thread "Probe lattice stiffness and anisotropy")
Correction: the 16:10Z entry said 94 math beans; the true count is 98.
Lean gaps (owner "fix all gap"): rpjz → PR #14909; fi1p parked on the bond-letter ruling (owner tap); 943d already done on main (00d370ec67), completed; vs2i → PR #14931 (exchange lemma + two conjectures); 0tiw, 006b, ukqh, 5jqv re-measured, each needs a math ruling. Precision: fl9i batch 1 → PR #14920. Earlier PRs #14871, #14887, #14890 with the steward.

- 2026-12-15 17:33Z manager heartbeat: open beans 2507 → 2163 (15:31Z 2194, −31; round 3 slices in progress). Table: /mnt/project-files/milestone-drain-2026-12-15/RESULT-round2-1732Z.md

- 2026-12-15 19:35Z manager: round 2/3 heartbeats closed. Open beans 2507 → 2173 (17:33Z 2163; +10 from new findings filed). Net drain has plateaued: what remains is owner-gated cards in sibling threads or research. Siblings keep working their slices per owner 15:34Z "have them keep work". Final table: /mnt/project-files/milestone-drain-2026-12-15/RESULT-round2-1934Z.md

## 2026-12-18 — lane 3: hkmt step 1
hkmt audited (ribbon TLMonObj already on main; gap = categorical S + modularity). PR #15442 (issue #15441): MathlibExt/RibbonTrace.lean, ribbon trace with cyclicity. Next: categorical S on JW simples.
- 2026-12-18: lane 3 PR #15442 merged; PR #15456 (hkmt 2a) to steward.

## 2026-12-20 11:35Z batch D log
Lane: witness/producer/precision. PR #16082 (precision cap fix) with the steward. qou-agvb skipped (claimed by thread "Drain citation and exposition beans"). qou-w3dm claimed and re-measured; branch claude/w3dm-scorecard-witness-refresh-2026-12-20 refreshes 2 of 3 stale scorecard witnesses. Next: qou-qrsp, 9f1c, pz4m, sv7h, t0fc, h0v1.

## 2026-12-20 12:10Z batch D log
qou-qrsp completed (sweep re-run: 0 of 55 producers re-pad). qou-9f1c re-checked: #7589 closed; #8010, #9104 drained elsewhere. PR #16092 (w3dm) and #16082 with the steward. Next: pz4m (math card), sv7h, t0fc, h0v1.

## 2026-12-20 12:40Z batch D log
Lane pass done: pz4m narrowed to its Lean defect (owner card P in this thread); sv7h, t0fc, h0v1 re-checked and noted (sv7h blocker done, research left; t0fc needs its own content card; h0v1 has 9 stale open PRs). Next: the rest of the lane list.

## 2026-12-20 14:00Z batch D log
Completed gpwr (pre-fix GP witnesses reproduce exactly) and qou-4pdh (Q_MP is 236 bits on main). qou-09lg narrowed. qou-515v claimed, fixed at the AME generator, PR next.

## 2026-12-20 14:40Z batch D log
qou-515v PR #16107 to the steward. qou-26f2 batch 3 (ratchet 25 -> 23) on branch claude/26f2-tautological-batch-2026-12-20. qou-2whe re-measured and narrowed.

## 2026-12-20 12:45Z batch D log
PR #16129 (raw-float64 red on main) and PR #16141 (pz4m Lean, owner card P option A) with the steward.

## 2026-12-20 12:40Z batch D log
Merged: #16082, #16092, #16107, #16112. qou-515v completed. Open with steward: #16129, #16141.

## 2026-12-20 13:00Z batch D log
Merged #16129 and #16141. qou-pz4m completed.

- 2026-12-20: PR #16166 (qou-hytc, molecular-trefoil-scan exact tolerances) was handed to the steward at head ccf54917.
- 2026-12-20: PRs #16172 and #16174 (qou-hytc) handed to the steward.
- 2026-12-20: PR #16186 (qou-cdvx resolver fix, PRODUCER_NOT_FOUND 21 to 2) and PR #16202 (magic-numbers exact region, owner ask) handed to the steward. Owner card on the next magic-numbers step is posted.
- 2026-12-20: PR #16234 (owner card, magic-numbers write-up) handed to the steward; PR #16202 updated with cut-off sensitivity.
- 2026-12-20: PR #16314 (frso round 2) handed to the steward.

- 2026-12-20 16:30Z: PR #16314 merged (spin-orbit source hunt round 2; q-oscillator orbit-orbit excluded for every C; open gap written up).

- 2026-12-20 17:16Z: PR #16347 merged (4 convention-C self-stale witnesses re-run under D) and PR #16349 merged (b4 classical-half probe reads the convention-D trace). Work item qou-w3dm.

- 2026-12-20 17:42Z: PR #16367 merged (Wenzl LR tr_M witness and its 1ppb cross-check re-run with the LR binary). Work item qou-w3dm.

- 2026-12-20 18:15Z slice 04 (carriers thread): 63xn Milnor PR #16355 + draft #16450; 86jb KZ flatness note in #16355, monodromy not started.

- 2026-12-20 18:12Z: PR #16386 merged (weight-value transport probe + Lean in convention D). 18:15Z: PR #16413 merged (probe-d attribution pins its historical value). Work item qou-w3dm.

- 2026-12-20 18:52Z: PR #16461 merged (paper V_(2,1) character difference restated for the canonical alternating-core words, owner card "Restate for current word"). Work item qou-w3dm.
- 2026-12-20: PR #16392 merged (#4404 c3 baseline in convention D, 3 deltalambda probes). Work item qou-w3dm.

- 2026-12-20 20:36-21:35Z (stability lane, strangler splits, debt 5 -> 0 each): PR #16541 merged (KashaevRatioExpansion), #16563 merged (KummerDilogHalf), #16590 merged (LinkingCount), #16609 merged (WhiteheadChainVolume). In the queue: #16627 (WhiteheadMasterErrRate), #16650 (ConfinementPhaseStratificationReal), #16634 (preregistered q-beta re-test), #16654 and #16658 (self-stale refresh batches 1-2). Work items qou-w3dm and the strangler claims file.
- 2026-12-20 21:56-22:17Z (stability lane): PR #16627 merged (WhiteheadMasterErrRate split, debt 5 -> 0), #16650 merged (ConfinementPhaseStratificationReal split, debt 5 -> 0), #16654 and #16658 merged (self-stale refresh batches 1-2, 100 witnesses with unchanged values). In the queue: #16634 (q-beta re-test, made exact at the steward's request), #16670 and #16680 (refresh batches 3-4). Work item qou-w3dm.
- 2026-12-20 22:34-23:45Z (stability lane): PR #16634 merged (preregistered q-beta re-test, exact), #16670 and #16680 merged (refresh batches 3-4, 99 witnesses), #16711 merged (q-beta harnesses on the current braid word, stale Lean comments fixed; owner card "Move scripts, fix Lean comments"). Work item qou-w3dm.

- 2026-12-22 09:25Z manager, round 4 (owner 09:15Z "Keep sibling queues filled"): open beans 2062. Untouched todo (since 12-19) 1,516, split into lanes in /mnt/project-files/milestone-drain-2026-12-22/ (BRIEF.md): A Lean 269 → knot-theory thread; B conjectures 386 → carriers thread; C exposition 223 → new thread requested; D stability/physics 638 → stability thread. Claim-before-work rule.

## 2026-12-22 09:40Z — resurgence lane resumed
Cards R1-R4 still unanswered (owner-gated). Ungated follow-up done: qou-fh47 re-status of docs/picard-lefschetz-plan.md, PR #17089 (issue #17086), handed to the steward.

- 2026-12-22 lane A (thread "Build knot-theory Lean layer"): PR #17095 (qou-csgy) to steward; closed with evidence svnb, bwrt, yax5, vvcw, 7t1n, n226; progress notes on f1qs, dyij, hkmt.

## 2026-12-22 resurgence lane — C1 x=q^-2
qou-qbe9x completed: PR #17129 (issue #17128), head e3832c70e8, handed to the merge steward. Apparent for 0<q<1 (proof); not apparent at q in {11/10,3/2,2,3} (exact certificate). Next: qou-l4t2 scoping audit, then qou-tr5s and qou-28qh.

## 2026-12-22T10:14Z thread "Drain the exposition backlog lane"

Lane C progress (thread "Drain the exposition backlog lane"): 20 beans closed as settled on main with quoted evidence. Seven conjecture beans proved in Lean on branch claude/project-thread-1nclwx (qou-pbgp, 1byl, 3e6u, fps7, m3ui, vor4, 3ovr); vor4 and 3ovr were false as stated and are corrected. Owner card posted in the thread asking to open the PR. Re-check of the rest continues.
- 2026-12-20 22:34-23:45Z (stability lane): PR #16634 merged (preregistered q-beta re-test, exact), #16670 and #16680 merged (refresh batches 3-4, 99 witnesses), #16711 merged (q-beta harnesses on the current braid word, stale Lean comments fixed; owner card "Move scripts, fix Lean comments"). Work item qou-w3dm.

- 2026-12-22 09:25Z manager, round 4 (owner 09:15Z "Keep sibling queues filled"): open beans 2062. Untouched todo (since 12-19) 1,516, split into lanes in /mnt/project-files/milestone-drain-2026-12-22/ (BRIEF.md): A Lean 269 → knot-theory thread; B conjectures 386 → carriers thread; C exposition 223 → new thread requested; D stability/physics 638 → stability thread. Claim-before-work rule.

## 2026-12-22 — lane D1 progress (thread "Derive the binding slope across the α step"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
- Closed with evidence: completed qou-6t49, qou-2srd (all children done), qou-k6is, qou-ccst, qou-gl32, qou-qs5m, qou-nq50; scrapped as superseded by the 2026-12-18 three-volume ruling: qou-vwu9, qou-akee, qou-ywsk, qou-dlet, qou-65xt.
- In progress: qou-nq51, qou-nq54 (complete when PR #17162 merges; owner tapped "Merge PR 17162").
- Remaining D1 items are research or derivation; next step is an owner card on which cluster to probe first.

## 2026-12-22 drain lane D3 (part 2) progress

All 209 items in D3-10v9-part2.tsv swept on main 11ee557d6c2. 8 closed with quoted evidence (qou-0w42, qou-g7f6, qou-nmpr, qou-2pnv, qou-04ub, qou-l2ob and two earlier). 1 precision fix prepared (qou-hgm6, mpmath patch in /mnt/project-files/drain-d3-2026-12-22/). 3 released with notes. 7 are claimed by other threads and were skipped. Three content items (parameter-locality block, idt1 supersede, qou-na7x Lean port) are on one owner card in thread "Prove the 3D binding network conjectures". The rest are open research items, last touched within the past week, with nothing to close mechanically.

## 2026-12-22 resurgence lane — afternoon
#17089 merged (qou-fh47 completed). #17106 renumbered to DR-1166..1169 (head 951c3b2f71). #17129 (25169ce2fb) and #17137 (110307a9f9) queued with the steward. qou-l4t2 scoping audit done; owner card for the next step. qou-tr5s stage 2 built, owner card before PR.

## 2026-12-22T11:30Z thread "Prove Bragg spacing for crystals" (FCC slice)

Six beans claimed. qou-lz3i: (111) layer specialisation in PR #17174, handed to the merge steward; stays in progress until merge. qou-nkm8, qou-x5zq, qou-jzsq: re-measured, still active Conditional scorecard rows with no proof route from the axioms; released to todo with notes. qou-fcct: Dec 13 range-inversion result recorded (a* = 0.4919, no menu hit); released. qou-fbqu: still blocked on stiffness; released. Also PR #16830 (prop:fcc-bragg-reflection) owner-approved for merge.

## 2026-12-22T11:05Z thread "Drain the exposition backlog lane"

Lane C progress: 28 beans closed so far. PR #17149 (seven conjectures proved) passes all gates at fff922e50f and waits for the owner's merge card. A second card asks to open a PR for qou-ga2n and qou-sq0y. Most of what is left is open conjectures, epics and owner questions.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1 (older half of the open conjectures). Lean proved, waiting on one owner card: qou-p6tm, qou-hr80, qou-asp7, qou-ikc9, qou-rgmv, qou-lpl9 (branch `claude/project-thread-b1d7sm`, commit 444b8e376a). Closed with evidence from main: qou-1v16, qou-gcwm, qou-4hbq. Released: qou-1t4i (needs litlfred/qou-private). Nothing merged by this lane yet.

## 2026-12-22 A2-lean-part2 (Bragg/FCC thread)

- qou-v62n + qou-93to: lem:generator-choice proved in Lean (`UGB.UnitalGroebner.GeneratorChoice.generator_choice`), PR #17213, owner card OK, with the steward.
- qou-lz3i follow-on: corner balance for every rotation system, PR #17189, owner card OK, with the steward.
- Triaged the rest: Leitner Ch. 6 (l625/l629/l631-633), formal-groups, Seifert genus (t0no), RSK (bjov), Milnor, Rosso-Jones, Markov/Alexander are multi-week (no Mathlib base). qou-bk8c (Buchberger converse) needs a modelling call: Def. 5.3 constructibility uses LT(u.LT(g).v), which can differ from LT(u.g.v) without a no-quasi-zeros hypothesis.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: PR #17226 opened (owner tap 11:28Z, DR-1171), going to the merge steward. Also closed on evidence from main: qou-cqup, qou-ylma, qou-a0li.


- 2026-12-22 drum thread: qou-yapk closed (already landed in PR #17110); qou-jhfp note added (21 matrix-form importers left as is).


- 2026-12-22 drum thread: qou-085a looked at and released (research-level; already a named premise). qou-u8sr not started: block conj:fibre-rank-naturality says the condition cannot come from the braided structure alone and needs the framework's fibre functor (open issue #12554), so it is research, not a Lean gap.


- 2026-12-22 drum thread: qou-uffu closed (already done: fullTwist_eq_smul plus the RibbonTwistRemainder lean.ref; provedIn now ram1997/qou-jyax). qou-ai99 and qou-1eiy handed back. What remains of ai99 is the general-n braid action on V^{⊗n} beside MathlibExt/QuasitriangularYangBaxter.lean, and 1eiy's lean.ref is QOU.MassTheory; both are folders this thread is excluded from.

## 2026-12-22 — lane D2-10v9-part1 progress (claude/project-thread-y44opg; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Lane file: `milestone-drain-2026-12-22/D2-10v9-part1.tsv` (184 beans). Triage: `D2-triage/triage.md`.
- Re-checked one by one, beans 1–91 (through `qou-fi1p`): **completed with evidence** qou-jgg0, qou-wkgp, qou-o0pa, qou-d5e8, qou-xy5f (gm4q was already done); **released, blocked on qou-cds1**: avt3, dtd3, dbau, avra, 4kgh; **released as open research** with a dated note: the rest.
- Owner card 2026-12-22 ("Fix the three defects, keep rest"): **PR #17223** (issue #17222) fixes qou-b7vr (vhat bar image), qou-tfj0 (three-path loader + stale literals) and the red assertion left after qou-xy5f. With the merge steward.
- Beans 92–184: screened through the triage for chores. Only **qou-4c5a** was one, and it was already done on main (closed with evidence; issue #11247 can be closed). The other 92 are derivations, re-scopes or probes that need an owner pick, or are blocked on qou-cds1 (qmnb, fgte); not claimed, left `todo` under the owner's "keep rest".
- Lane has no chores left.
Checked against qou `main` at `6395eb2455`.

## 2026-12-22 lane D (then D4) progress — thread "Drain the stability backlog chores"

Closed with evidence: gm4q, qou-o922, qou-nro6, qou-fjpw. Merged: #17205 (qou-vfy1 disagreements 2 → 0, ACCURACY AME row). With merge steward: #17156 (q0 stamps, qou-3f7a), #17166 (hollowness audit, qou-lpio), #17187 (three stale probes, qou-ncyx/g94g/36i2; owner card "Fix all three"). Filed: qou-c69j, qou-8089. qou-lpc1 handed to the steward cache lane.


- 2026-12-22 drum thread: claimed qou-jyax (Ram Thm 3.23 proof drafted; owner card posted).



2026-12-22 12:20Z heartbeat (round 4): 2,035 open (2,062 at 09:25Z; 92 filed at 12:10Z on the owner's 'File all of them'). Every open bean is under a milestone. Lane todo counts: A1 108, A2 99, B1 176, B2 185, C 173, D1 126, D2 175, D3 223, D4 66, E 83, G 16. D2 and D3 were refilled with chores and probes; the drum thread took qou-jyax. Closed as landed with main evidence: su6h, apwi (by me); yapk, jhfp, uffu, n0x8 (by siblings). Repaired 10 beans whose updated_at held Lean text.

- 2026-12-22 ~12:30Z (D1 lane): completed qou-nq51, nq54 (PR #17162 merged), 0h5b (PR #16830), 47mt (PR #14093), 1lob (PR #14258; issue #14250 closed), vk9a (PR #12131; issue #12125 closed). PR #17235 (basis-free photon Cartan split, qou-ug27) is ready with a merge card. qou-yidh: gr H3 is quadratic over Z[h] (probe in #17172). qou-2djn released (no unfitted candidate). Triage notes on g6hv, 5fmu, x3zm, wrkp. Next: diatomic leads.


- 2026-12-22 drum thread: qou-jyax done (PR #17274, owner-approved).


- 2026-12-22 drum thread: claimed qou-hjsc.


- 2026-12-22 drum thread: qou-hjsc proved (card posted); qou-gru6 already closed; qou-puex steps 1–2 done (card posted).

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

2026-12-22 13:34Z exposition lane C: PR 17149 merged, 7 beans closed; afvf, k5jb, q40u closed on evidence. 38 of 223 closed. PR 17282 open, waiting for the owner's merge card. Rest: conjectures, epics, Lean KG backfill (11963 modules need a block, was 4132 on 2026-11-28), and a voice re-drain of about 370 hits that needs an owner card.
- 2026-12-22: lane A: #17203 merged (r765, Markov trace over any ring, owner card); closed mhx0, lncp, t2ot with evidence.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: PR #17226 merged 13:37Z. Completed qou-p6tm, qou-asp7, qou-ikc9, qou-rgmv, qou-lpl9, qou-adgd, qou-jplv; qou-hr80 released (content block needs the owner).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: screened qou-r111, 524t, 085a, t28w, p494, y7o7, hrom, a6vt, cons, yl86, 1n7g, yi7h. qou-r111 and qou-cons are proved on `claude/project-thread-b1d7sm` and wait for the owner's card; hrom item (1) was already on main; the others stay open mathematics.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: completed qou-q95i, qou-j3dk (issue #14218 closed) and qou-7795 (issue #13921 closed), all already settled on main. qou-7o3f is in draft PR #17282 (another thread).

- 2026-12-22 lane R5-N1 (quantum groups): qou-ai99, qou-rzug, qou-6jw4 were already closed as duplicates. Claimed qou-saiv, qou-07pq, qou-t3cm. qou-86jb stays with "Make the conjecture carriers honest statements".

## 2026-12-22 15:45Z — round 5, lane cited-blocks-not-checked ("Reconcile the compute and accuracy backlog")
Measured on main 0145027731. Of the 21 blocks with provedIn, a lean.ref and validation not_checked:
- leanok (2): prop:jonquiere-cyclotomic-tate-rationality, prop:y-lambda-recipe-from-partition. lean-direct exit 0, axioms propext/Classical.choice/Quot.sound. Chore PR #17330, handed to the steward.
- Partial lean.ref, open bean already covers it (14): alexander (1js9), feynman-eigenbasis (4r7w/gmi3/qy9v), knot-eigenbasis-complete (vaxh), markov (37dd), descartes (bqt0), bn-mtc-action (d6of), rj-canonical-inner-product (rxun), universal-braid-branching (urho), jucys-murphy (x1ex), lr-tensor (dk0e), macdonald-hook-telescope (vs34), nucleon-borromean (xx66), schur-weyl-mass (m9sh/p48p), skew-poisson (n7c8).
- Partial, and the owner already accepted the citation for the rest (2): degree-one-braid (xes2 scrapped, owner card 2026-12-15 "Scrap 5 cited, keep 8 gaps"), thurston-volume-additivity (730x closed as out of reach, PR #17002).
- Partial, no bean: filed qou-g7f9 (Borel rank), qou-8e6n (Weil bound), qou-ib8r (HH^k vanishing for separable algebras). These are math; they go on an owner card.

## 2026-12-22, lane R5-N7 ("Prove cited information and knot results in Lean")

Claimed qou-oudp, qou-t3wz and qou-t3cf. qou-xa8x was already closed as a duplicate of qou-12h1.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

B1 lane: PR #17306 open with the merge steward. qou-e1uf proved and qou-zx5l disproved in Lean, both waiting on one owner card.

## 2026-12-22 16:00Z — D4 / R5 progress (thread "Drain the stability backlog chores")
Closed with evidence: qou-wv8g (all 12 salvage modules on main), qou-ng5n (17 retired-pin live hits all legitimate), qou-vexw (938/0 content-sibling sweep supersedes the 382 list). PRs to the steward: #17343 (decision log back-fill, 620 rulings, qou-ijse), #17347 (references library re-sync, 423 entries, qou-4ads). Since this morning: #17156, #17166, #17187, #17205 merged.


## 2026-12-22 16:05Z stale-claim sweep (lattice-stiffness thread)
287 in-progress beans quiet >48 h, outside the round-5 lane files and not named by any open PR, reset to todo with a note (owner rule 2026-11-29). Held: 20 in lane files, 19 named by open PRs, handoff/swarm/sprint beans and prn1. Freed ids by area: /mnt/project-files/milestone-drain-2026-12-22/round5/freed-2026-12-22-stale-claims.tsv

## 2026-12-22T15:58:54Z, lane 3 of 3 (R5-N2)

qou-tx5g, qou-n0wz, qou-vfmg and qou-dm62 are proved in Lean on a local branch; one owner card is posted. PR #17325 waits for its merge card. Filed qou-1tp7 (chi-minus-six chain, steps 4 and 5).

R5-N4 (thread "Clear the stabilization platform chores"): PR #17375 ready at 6cd7e8e39278, covers qou-8089, qou-5788, qou-ip2a, qou-xx46, qou-orb6. qou-bb0i and qou-mt4n closed with evidence.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

B1 lane: qou-xzlt, qou-epy2 and qou-nalu completed (Whitehead link volume limit is proved on main, rebuilt from source). PR #17306 updated to main b8421f26e5.

2026-12-22, thread "Prove cited descent and Bring results in Lean": k6ch, hd2t, vyjx cores proved, bqt0 algebraic core proved (curve facts stay cited), iext waits on branch lane2-markov-weights. Branch claude/project-thread-o8iu95 at 84619ba9cb; owner card posted for opening the PR. Lane has no further claimed items.

- 2026-12-22 lane R5-N1: saiv proved, 07pq proved for sl2, t3cm flatness proved for all n (branch claude/project-thread-ulzdgk, ab3fb1d80, issue #17388). PR and the leanok correction wait on two owner cards.


2026-12-22 16:12Z heartbeat (round 5, owner 15:07Z 'keep all queues filled ... 100% complete'): 1,910 open; stabilization tree 150 (157 at 15:15Z); open cited-result Lean beans 62 (67). The stale-claim sweep released 287 beans into 7 new lanes (F1–F6b). The account is at its concurrent-session limit, so the sibling count is maxed. Witness sweep (qou-5glq, 882 stale) sharded across 4 threads. Cross-repo migration brief written, waiting on the owner to attach cat-harness, tools, core and sci. Map: /mnt/project-files/milestone-drain-2026-12-22/round5/README.md. Only non-claude ready PR: #15963, handed to the steward.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1 (open conjectures, older half): qou-r111, qou-cons (PR #17306 merged) and qou-rc4t completed. qou-1gpn proved at finite rank, awaiting an owner card. Open card out for the replaced positivity conjecture and the Markov-trace CLT.

- 2026-12-22 lane R5-N1: universal R-matrix of U_q(sl2) proved (e128f23f2), on the drain thread's request. Next: weight multiplicities in rank 2 and up (qou-07pq), then the Casimir monodromy (qou-t3cm).

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): qou-nfn4 proved on a branch, owner card pending; new content bean qou-tj1x.

2026-12-22T16:45Z lane R5-N4 (thread "Clear the stabilization platform chores"): PR #17375 (8089, 5788, ip2a, xx46, orb6) waits in train 380. Second batch (vstf, c69j, rpgi, w3dm) committed locally, checks running. Own-script-stale witness re-run: 201 of 518 producers, shared with bean qou-5glq by agreement.

## 2026-12-22T16:46:09Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Lane F5 (36 items): 7 closed as already on main. Five Lean results are on branch claude/project-thread-khtbm3 (81793316f7), waiting on an owner card to open one PR: gauge self-coupling values (cr2v, v1me, 5e3y), tangent-number top window (qc3e, conjecture C1), lepton words in S3 (xs4g), figure-eight Stokes integrality and determinant (s5qs), all-nuclei bond shadow (qqm4). Strangler diff clean on 14 ratchets, KG check PASS. p9vd is covered by PR 16421. The other items were read, not worked: they are open conjectures or named choices with no proof route recorded.

2026-12-22 (thread "Complete the universe chapter, blocks A–M"): 19 of the 20 assigned items closed as already on main; ten agreement reviews in PR #17402, handed to the merge steward; two jet results on an owner card. Next: self-serve pool.

## 2026-12-22T16:52Z thread "Drain the exposition backlog lane"

Lane C (exposition): 40 of 223 closed (ga2n, sq0y with PR 17282). PR 17376 (page of Lean files without a block) merged. 24 rewording PRs, 17350 to 17373, wait on an owner merge card.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-gkco completed. qou-icx5 and qou-03lh proved (every regime of the dilogarithm limit). Two owner cards open in the lane thread.

## 2026-12-22 — R5-N1, thread "Prove cited quantum-group results in Lean"
qou-07pq: weight multiplicities, simplicity and uniqueness for sl(n+1) proved locally (bundle in /mnt/project-files/quantum-group-lane/). Two owner cards open: the pull request, and the validation flag of prop:quantum-weight-multiplicities.

## 2026-12-22 — R5-F4, thread "Complete the surreals appendix results"
28 of 29 surreals-appendix result-completeness items closed on main evidence (0 findings, all linked Lean compiles, standard axioms only). qou-x40x stays open with new qou-dl5p: the 4_1 Habiro-tail action pi^2/5 is proved with no hypotheses on branch claude/project-thread-dj3ne9, and two wrong numbers in its remarks are corrected; both wait for an owner card. qou-si8d, qou-sdbm, qou-d61q (conjectures) and qou-g7f9 (Lean of a cited result) stay open.

2026-12-22: lane R5-F3 (mass-theory i-p), thread "Complete the mass theory results, I-P": all 31 beans checked and closed, epic qou-hitc closed; took qou-1p1l (owner card open).



2026-12-22 17:12Z heartbeat: 1,773 open (1,910 at 16:12Z, down 137 in an hour). Stabilization tree 154; open cited-result Lean beans 65. The other swarm still has only #15963 ready, already with the steward. My thread-message budget is spent until 09:18Z tomorrow, so lanes self-serve from round5/SELF-SERVE-POOL.txt (94 todo), and the coordinator points idle threads there. Lane R5-F3 (hitc) is finished; R5-F1 rows 21-40 are done.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-kifs and qou-ic22 completed with evidence. Next candidate: qou-wv2b (surface relation on the Bring map for any group).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-wv2b and qou-4k93 completed with evidence (already proved on main).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Correction: qou-4k93 is reopened (content block missing). qou-wv2b stays completed.

## 2026-12-22 lane R5-N7 log (thread "Prove cited information and knot results in Lean")

- qou-xa8x, qou-oudp, qou-t3wz, qou-t3cf: all four proved in Lean on `claude/project-thread-g0novz`, head f4257de585. One owner card covers opening and merging the pull request; it is open.
- Gates at f4257de585: kg-update-check PASS, strangler-ratchet-diff clean (14 ratchets), paper-preflight pass.
- Build note: `scripts/build-missing-mathlib-oleans.sh` omits Mathlib's `maxSynthPendingDepth=3` and fails on some CStarAlgebra files. The branch needs Mathlib oleans under `Analysis/CStarAlgebra/ContinuousFunctionalCalculus`, `Analysis/CStarAlgebra/ContinuousLinearMap` and `LinearAlgebra/Eigenspace/Minpoly`, built with `-DmaxSynthPendingDepth=3 -DautoImplicit=false`.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-rlkw, qou-dizz, qou-r1si, qou-58rx completed with evidence.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-j1ld released with a size estimate; qou-lx8f left to its owner decision.

## 2026-12-22T17:28Z thread "Drain the exposition backlog lane"

## 2026-12-22 merge-queue warning on main
PR 17305 (warn on new Lean names, ids and first person; rulings DR-1176 and DR-1177) is merged. Issue 17303 stays open for the 24 rewording PRs 17350-17373 and the em-coupling-projection leftover.

## 2026-12-22 — R5-N1: PR #17416 opened
Handed to the merge steward at `40db9f875`. The follow-up set for qou-07pq is local (bundle); qou-t3cm (monodromy) is next.

2026-12-22, descent/Bring thread: draft PR #17438 opened (owner card). qou-6w0j Lean and wording ready, card out. Pool checked again: w8es, khmu, gu23, q4yr, tmeq need an owner choice, open research, or another PR first; left todo.

## 2026-12-22 — R5-N1: qou-t3cm, monodromy of the Casimir connection built in Lean (local)
Numerical and formal representation of B_n; the gap to Toledano Laredo Theorem 7.1 is named on qou-t3cm.

## 2026-12-22T17:55:12Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Draft PR #17456 opened (issue #17455) with the five approved results. Local commits after 81793316f7 (rat8, wka6, s5qs index) are held off the PR until their own card is answered; patches in /mnt/project-files/milestone-drain-2026-12-22/f5-lean/patches/.

## 2026-12-22T18:04:15Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Pushed to PR #17456 at 61448cba64 (owner tapped "Add to the open PR", 2026-12-22T18:03Z). Merging waits on its own card.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-tmmt completed. Three owner-approved PRs in turn: #17444 open; dilogarithm theorem and the unitarity counterexample prepared.

## 2026-12-22 — R5-N1: monodromy comparison (Toledano Laredo Cor. 3.6) proved, weight-multiplicity block marked as cited (local)
- 2026-12-22 18:1xZ, lane R5-N7: PR 17454 (four cited results) opened on the owner's card and handed to the steward. Search for results marked leanok whose Lean assumes something unsatisfiable: a script read the signatures of 352 of 402 leanok blocks (the other 50, four of them results, did not resolve in the script) and I read the class, structure and universal hypotheses it listed. No further contradictory hypothesis found. One mismatch found: prop:skein-generation, now proved (qou-r2uk).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: qou-fl77 proved in Lean, waiting for an owner card; PR #17444 with the steward, two approved PRs queued behind it.

## 2026-12-22 — R5-N1: quantum dual pair for 2 x 2 (commuting actions, equal quasi-R-matrices) proved (local)

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PRs #17375 and #17409 merged; #17535 (batch 3: s12u, 7aum, zymu, h0v1, w3dm, c3 scope) is with the steward at f34646c47bd, all merge checks pass. Next: close drafts #13401, #13422-#13426 after it merges, then the remaining chores.



2026-12-22 19:12Z heartbeat: 1,734 open; stabilization tree 143; open cited-result Lean beans 45 (67 at 15:15Z). The other swarm (antigravity/ branches) has 8 new ready PRs: 17558, 17557, 17556, 17544, 17543, 17541, 17538, 17528. Several work qou-sdx8 slices, which overlaps the compute thread's sdx8 slice. Flagged for the steward via my thread, since my thread-message budget is spent until 09:18Z.

## 2026-12-22 — R5-N1: quantum Weyl element = R-matrix for 2 x 2 (Toledano Laredo, Thm 6.5, two rows) proved (local)

2026-12-22 19:20Z, thread "Prove cited information and knot results in Lean": on branch claude/project-thread-g0novz (head 57ce757402), waiting for owner cards: twelve Lean links (qou-lnk7), Klein's icosahedral quotient (qou-kle5), Khesin's Theorem 2.2 (qou-hgi3), DeTurck and Gluck's Theorem 7 on R^3 (qou-dtg7). Next: qou-76q6, every knot unknots by crossing changes.

## 2026-12-22 — R5-N1: coproduct of the quantum Weyl element (Lusztig 5.3.4) proved over commutative rings (local)

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17456 merged 2026-12-22 (eight Lean results). What this item still needs is unchanged from the previous note.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

qou-s8gi (6_1 recursion) and qou-fl77 (Tait edge weight) both proved; one owner card for both, issue #17575. PR 17444 re-merged with main at d91241fc3b.

## 2026-12-22T19:52Z thread "Drain the exposition backlog lane"

2026-12-22 19:37Z: all 24 rewording PRs (#17350 to #17373) and #15963 are merged. Main now has 1 L1 "Lean" group left from before (`mass-theory/em-coupling-projection.md`, needs its own owner answer) and about 15 files that name Lean and arrived with other PRs merged today, among them `mass-theory/jet-prefix-gb-filtration`, `mass-theory/conj-atom-braid-exterior-algebra`, `observations/mirror-conjugation-unit-circle-proof`, `stochastic-mechanics/graded-baer-star-Hq` and `reverse-limit-q-to-infinity`. List them with `bun run folio/pipeline/voice-leak-audit.ts`.

2026-12-22 19:55Z: the 15 files (em-coupling-projection included) are reworded on branch `claude/voice-followup`, with four corrections of older statements from the agreement review. The owner card for opening and merging is posted. Minor items the reviewer left: `particles-defined/categorical-neutron-exists` ("Archimedean specialisation" paragraph describes nothing that follows), `mass-theory/em-coupling-projection` ("lives in $R$" is loose), `stochastic-mechanics/reverse-limit-q-to-infinity` ("Significance", "GB filtration level" and the q = 1 table cell), and the level-0 bound of the counting barrier against Lean's `PolyBounded`.



2026-12-22 20:12Z heartbeat: 1,725 open; stabilization tree 142; cited-result Lean beans 46; 1 open bean without a milestone. The other swarm has 8 new ready PRs: 17582, 17579, 17576, 17574, 17573, 17568, 17567, 17566 (sdx8, sdx9 and 3f7a). 17557, 17543 and 17541 are still waiting; 17558, 17556, 17544, 17538 and 17528 have left the ready list.

2026-12-22 20:35Z (lane R5-N7): PR #17613 with the merge steward (Klein, Khesin, DeTurck-Gluck on R^3, unknotting by crossing changes, residue theorem, twelve corrected Lean links). Proved since and waiting for one owner card: Hermite-Lindemann with pi and Baker for rational coefficients (qou-hlr1), Zagier's bound (qou-kzs1), the method of moments (qou-mfs1), the hexagon's even depth-one values (qou-hxg1).

## 2026-12-22 — R5-N1: second batch is PR #17618; Toledano Laredo Theorem 6.5 proved for any number of columns (local)
## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17444 merged. PR #17630 (dilogarithm theorem) with the merge steward. Approved and waiting for the branch: counterexample proposition + shell-conjecture fix; 6_1 recursion + Tait weight (#17575); pi^2/(4n) curve area, proved in Lean for every real n > 1 (#17606).

2026-12-22: thread "Clear stalled milestone items, part 2": PRs 17495 and 17629 in the merge queue; third strangler batch and qou-9c5t kernels done on branches, one owner card open for both.



2026-12-22 21:12Z heartbeat: 1,703 open; stabilization tree 142; cited-result Lean beans 36. The other swarm has 21 ready PRs: 10 new (17643, 17641, 17639, 17638, 17635, 17634, 17632, 17631, 17627, 17621, 17609) and the rest still waiting. Checks move to every 3 h until thread messaging resets at 09:18Z.

## 2026-12-22 — R5-N1: quantum sl_(r+1) at every q not a root of unity: classification, weight multiplicities and tensor rule proved (qou-07pq, local, third batch). PR #17618 re-merged with main, head 488333659bde, with the steward.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

B1 lane: PRs 3-5 (issues #17633, #17575, #17606) are finished and wait for the single branch behind #17630; card posted asking for separate branches. qou-8wbk and the first step of qou-vlow proved (issue #17669, card posted).

## 2026-12-22T21:43Z thread "Drain the exposition backlog lane"

Stock "Archimedean specialisation" paragraph ("What follows sits on the archimedean side of ... wall"): 79 blocks carry it with no block-specific sentence; in 75 it is the last paragraph, so nothing follows, and in `particles-defined/categorical-neutron-exists` and `particles-defined/hadron` only a Scope note does. Owner card posted 2026-12-22 21:55Z (remove / replace with one exact line / leave). List and script: `/mnt/project-files/exposition-lane/arch.json`, `arch.py`, `arch2.py`. No edit before the answer.

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
Batches 1 to 3 are merged. Next: the schemas/ declaration (qou-pjfi).

## 2026-12-22T21:47Z thread "Drain the exposition backlog lane"

PR #17585 merged 2026-12-22 21:44Z. On main at 286c7ee896 the voice audit finds 0 declaration names (L2), 1 "Lean" (L1, `mass-endomorphism/binding-period-involution-statistic-proof.md:8`) and 3 "we" (L3: `lifting-and-descent/categorical-jet-prolongation-proof.md:5`, `mass-endomorphism/rogers-dilogarithm-real-line-proof.md:11`, `appendix-mass-binding-algorithms/fivetwo-saddle-integral-proof.md:8`), all from other PRs merged today. They go into the next exposition PR; then issue #17303 can close. PR #17660 (small slips) is with the steward at fb145db1a9.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

B1 lane: qou-jv2n completed on evidence; qou-tgq7 and qou-gd5s proved in Lean, same card as qou-8wbk and qou-vlow (issue #17669). PR #17630 updated to head 15b92c4b79.

## 2026-12-22 — R5-N1: complete reducibility for quantum sl_(r+1) at every q not a root of unity proved (qou-07pq, local, third batch). PR #17618 still open, mergeable.

## 2026-12-22 — R5-N1: q-Casimir eigenvalue [j][j+1] on V_j proved, QuantumSu2Relations instantiated (qou-3exy, local, third batch).

2026-12-22 22:30Z (thread "Clear stalled milestone items, part 1"): PRs 17502, 17625, 17637 and 17581 merged. Closed w5go, kz9i, xbyp, kp44, az9l, dglp, mtx9. Released with a merged slice and a list of what is left: 6f4w, ct0m, oc4v, 0yxl, sbgk, 9li9, zljf.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Lane B1: PR #17630 merged; #17699, #17702, #17710 open and with the steward. qou-trns and qou-8v3k completed. qou-6pib and qou-x2ob (smooth) proved, card posted.

## 2026-12-22T22:48Z thread "Drain the exposition backlog lane"

Findings of the independent readers of 2026-12-22 (PRs #17660, #17697), older than those PRs and not fixed. Each is a content change that needs an owner card.

- Five blocks (categorical-proton-exists, markov-trace-ratio-exact, qbeta-delta-tau-canonical-conditional-q2-minus-1-factor, kelvin-dispersion-derivation, binding-closure-conditional): corrected on branch `claude/five-corrections`, owner card posted 2026-12-22.
- `n-equals-1-vacuous-magic.lean` (sibling) no longer elaborates: should read `IsAlgebraicallyPrime (tensorSpanAt q) 1`.
- `hecke-markov-transition`: (ii) needs real q ≠ 0; (iii) should take x ∈ H_n; the opening conflicts with (ii).
- `interface-knot-markov-z`: atomic braid in H_{3A} against a definition in H_{A+Z}; the vacuum trace must be invertible.
- `commutative-chirality-vanishes-proof`: χ^sym also needs a non-zero limit.
- `chirality-dual-space-derivation`: "All six" patterns against three.
- `h3-markov-wenzl-weights`: "Scope note below" is missing; [2]_q must be invertible; c is undefined.
- `surreal-squeeze`: "any positive standard real" is wrong; cites the wrong definition.
- `figure-eight-branching-rule`: needs k ≥ 3. `knot-factor-borromean-composite`: h is undefined.
- `pauli-factor-wedderburn`: "does not detect bosonic or fermionic content" does not follow.
- `mobius-energy`: check the constant. `q-heat-kernel-peter-weyl`: the opening covers two-row partitions only. `trace-ratio-observable`: p = A−1 and nonvanishing are assumed.
- Titles that overclaim: `binding-error-amplification`, `skein-finiteness-bound`, `prop-rigid-monoidal-structural-gap-invariance`. Lean header: `confinement-nf-partial-proof.lean`.
- `mass-theory/reidemeister-mass-invariance` and others call the electron a trefoil; the ruling is σ₀σ₁σ₀, a Hopf link.
- `fluid-dynamics/vortex-intensity-modes`, `observations/bec-vortex-data`: use a different q-deformed Kelvin dispersion from kelvin-dispersion-derivation. `q-ns-proof-strategy`: decay rate ν[k]²/L² against ν/2 there.
- `mass-theory/markov-trace-ratio-exact.lean` (old sibling, not the lean.ref): docstring calls J the Jones polynomial and says the factor ignores the braid.
- Stale links or notes: `mobius-energy-proof.ts`, `skein-crossing-asymmetry-prop-proof.ts`, `level-sufficiency.ts`, `skein-finiteness-bound.ts`, `trace-ratio-observable.ts`, `lusztig-canonical-basis-q-eq-1.md` line 23, `jones-markov-weights-unique` ("cited, not formalised" may be out of date).

2026-12-22 23:15Z (thread "Clear stalled milestone items, part 1"): PRs 17570 and 17649 merged. Closed 4f8t, ty63. Slices merged and claims released: srvu, sdx5, 6irj.



2026-12-23 00:12Z heartbeat: 1,640 open; stabilization tree 131; cited-result Lean beans 27; the beans CLI runs. The other swarm has 53 ready PRs, 32 of them new; the new ones were sent to the steward. Dry lanes take from temporary-results/ALLOCATION.md first.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17790 merged; Littlewood theorem approved, PR next; lattice Green function (#17815) and Hecke character formula (#17828) proved, card next.

## 2026-12-23 - lane R5-N1
PR 17838 merged. qou-07pq proved for every finite type, card posted. Claimed next: R-matrix of U_q(g) for every finite type (layer for Kohno-Drinfeld outside type A, qou-86jb).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17840 merged. Two owner cards open: #17815 with #17828, and #17865 with #17866 and #17873. All five are proved and saved as patches in the project folder.

## 2026-12-23T01:50Z thread "Drain the exposition backlog lane"

PR 17774 (five corrections, #17773) merged on 23 December 2026.

## 2026-12-23 (01:55Z) - lane R5-N1
R-matrix of U_q(g) for every finite type PROVED (standard axioms, no admit); on one owner card with qou-07pq, branch claude/project-thread-ulzdgk f357984bc69.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-23 (lane: open conjectures). Three more cited classes are now proved in Lean, saved on local branches and offered to the owner on one card with Haberland (#17888): Koblitz–Ogus criterion (#17914, class DeligneKoblitzOgus removed); Gauss-sum criterion (#17932): the class StickelbergerTateType was FALSE (F_16, N = 5, m = [1/5] − 3[2/5]) and is replaced by a proved criterion over integral domains; Gross–Koblitz formula (#17959, class GrossKoblitz removed, MoritaGamma.gaussSum_eq in QOU/Transcendental/MathlibExt/GrossKoblitz/). Patch: /mnt/project-files/open-conjectures-lane/koblitz-ogus-stickelberger-grosskoblitz.patch. Standard axioms only.

## 2026-12-23 - lane R5-N1
Drinfeld-Kohno PROVED for every finite-dimensional sl_2-module (qou-86jb), standard axioms; one owner card with qou-07pq and the R-matrix. Next: qou-t3cm, the KZ side for symmetric powers of C^k, every k.


2026-12-23 04:12Z heartbeat: 1,630 open; stabilization tree 134; cited-result Lean beans 20. The other swarm has 92 ready PRs, 39 new; none of the 53 listed earlier has merged. Sent to the steward with the saturation-meta-merge suggestion.



2026-12-23 06:12Z heartbeat: 1,639 open; stabilization tree 130; cited-result Lean beans 20, all but about five claimed. The other swarm has 53 ready PRs, down from 92; 6 new ones were sent to the steward. Checks now run every 3 h.

## 2026-12-23 — R5-N4 progress
qou-a3l1 closed (PR #17990). 13 conflicting Antigravity PRs merged with main locally, checks pass, waiting for permission to push; #17641 on hold (old neutron mass).

2026-12-23 07:52Z, R5-N4: 15 more skill overlays done (26 in all, #18104). PR #18096 is in the steward's train 411. Found on the way: validate-references-human-review.ts cannot run in qou because nothing loads qou's reference registry into it.



2026-12-23 09:25Z heartbeat: 1,622 open; stabilization tree 130; cited-result Lean beans 20. The other swarm has 16 ready PRs, down from 53; 15 new ones sent to the steward. litlfred's CommRing rule (07:17Z) was sent to 13 lanes.

## 2026-12-23 — quantum-group lane: PR #18094 re-merged with main

Head 54f7447887f, checks pass, with the merge steward (qou-86jb, qou-07pq close after it lands). qou-t3cm: proof complete and checked on a local branch, waits for that merge and then the owner's card.

2026-12-23 (10:55Z), lane R5-N1: qou-et5f is proved on the branch (`KZHolonomy.colour_tube_monodromy`, `colour_tube_monodromy_formal`); PR 18094 (qou-07pq, qou-86jb) is with the merge steward. Next: one owner card for qou-t3cm and qou-et5f once the branch is free.

2026-12-23 12:02Z (thread "Clear the stabilization platform chores"): #18216 and folio-assistant#3244 merged, beans tzej and 4rhu closed. #18277 (knot tables, skill overlays, check tools, smaller previews; issue #18276) is in the merge queue. cat-harness-tools#2724 (packed preview record) merged by owner tap 11:57Z. Next in qou: package updates (#18209), then the re-pin to 23e44dfc3 with the second set of preview rules. ghum stays open: 115 TS2353 left.



2026-12-23 12:22Z heartbeat: 1,610 open; stabilization tree 122; cited-result Lean beans 19. The other swarm has 24 ready PRs; 23 new ones sent to the steward.

- 2026-12-23 14:1xZ (R5-N1, thread 'Prove cited quantum-group results in Lean'): qou-3fxj, qou-bdhw, qou-iphk, qou-t3cm, qou-et5f proved in Lean over a commutative ring, card posted, PR waits for #18094. CLAIMED next: `eightfold-way/q-deformation-weight-lattice` (its sentence 'Rep U_q(g) is tensor-equivalent to Rep g' is false for q not a root of unity: no symmetric braiding exists; correction and proof in progress) and the cited (I3, Y) weight paragraph of `braids-and-knots/a2-from-three-strands`.

- 2026-12-23 13:55Z (R5-N1): PR #18094 merged; qou-07pq and qou-86jb closed. New: `QuantumWeight.quantum_modules_no_symmetry` (Rep U_q(g) has no symmetry, every finite type, any nontrivial commutative ring with the q-integers units; the opposite sentence in rem:q-deformation-weight-lattice is corrected) and `QOU.Eightfold.A2.a2_root_system` (triplet and octet weights). Layer: 5 files, about 1,100 lines. On one owner card with the earlier five results; local head 2ccc08b5abd, bundle in the project files.

- 2026-12-23 (R5-N1): in PR #18374, head e67891a5d3, owner card tap 13:57Z (DR-2418); handed to the merge steward. 



2026-12-23 15:22Z heartbeat: 1,602 open; stabilization tree 120; cited-result Lean beans 15. The other swarm has 28 ready PRs; 27 new ones sent to the steward. The new thread "Prove PBW and crystal results for rank two" holds SST 2.16 and 2.17.

Lane R5-N4, 2026-12-23: sci #362 to #365 merged, #366 open (co63). qou #18403 and the re-pin after it are held by the merge queue under the owner's accuracy limit; no value changes in it.

2026-12-23 17:43Z (thread "Clear the stabilization platform chores"): merged tools #2647, core #1020 to #1022, science #368 and #369; version update for qou handed to the merge steward as #18478. The 120 cited results without a Lean statement are ranked in round5/cited-120-ranked.tsv: 25 are used by the paper (one bean each, tag cited-result), 38 only by the companion papers, 57 by no block.



2026-12-23 18:22Z heartbeat: 1,653 open; stabilization tree 173 (up from 116, because 59 cited-result beans were filed: the 34 stated without proof and the 25 used but unstated); 66 open beans tagged cited-result. The other swarm has 43 ready PRs; 15 new ones sent to the steward.



2026-12-23 21:32Z heartbeat: 1,640 open; stabilization tree 166; 59 open cited-result beans, 15 of them todo, almost all with a lane. Free: q0qn (Taylor–Woodward 9.0.6). No new ready PRs from the other swarm (43 waiting).



2026-12-24 00:32Z heartbeat: 1,628 open; stabilization tree 151 (166 at 21:32Z); 37 open cited-result beans (59 at 21:32Z). No new ready PRs from the other swarm; merging is paused until the owner answers the steward's card. Lanes report as they finish, so checks move to every 6 h.

2026-12-24 (R5-N4): owner-decision list with dispatch table written (round5/owner-decisions.md). Stale items closed with evidence, the rest given a next step, unclaimed ones tagged needs-worker. 20 unused scripts binned (owner card, qou-qg1u). Two cards open: three SU(2) examples, three wording slips (qou-sz0i, qou-3saf).



2026-12-24 06:35Z heartbeat: 1,620 open; stabilization tree 167 (151 at 00:32Z; the fs4r reread reopened items as needs-worker); 51 open cited-result beans. No new ready PRs from the other swarm. Refilled 7 idle threads with strangler-debt rows: 9wqx, dr17, tnz6, tpcm, tnz7, w4la, tnz3.

2026-12-24 07:35Z platform chores: 18601 merged; 18778 open and with the steward; ah50 closed; next refkeys (18598), then SU(2) (18647).



2026-12-26 16:08Z heartbeat. The 12-24 08:40Z check was cut off and ran 2 days late. 1,565 open; stabilization tree 135 (167 at 12-24 06:35Z); 23 open cited-result beans (51). No new ready PRs from the other swarm. No refill: per the coordinator's 12-24 07:43Z rule, first-principles chain threads get free places first, and the owner's merge window ended 12-24 15:59Z. Checks are now daily.

2026-12-26 16:25Z, lane R5-N4: 18778 merged; 20035 (citation keys) with the merge steward; SU(2) corrections (issue 18647) next.

2026-12-26 (thread Prove cited quantum-group results in Lean): PRs 18738, 18774, 18784, 18816, 18838 are on main since 24 December. Ready with all repository checks passed, not pushed, waiting for the owner's card: Fulman 1.2 (qou-fu12), Besser 2.1 and 2.2 (qou-bs21). A second card asks about three wrong citations in paper text (Ram, Wenzl, Fulman's rate). Next candidate, not claimed: Coleman's theorem, s0025-5718-07-02027-3#theorem:2.7.

2026-12-26 17:35Z, lane R5-N4: site publish on main fails since 12-25 14:16Z at check:l1-complete. Fix ready: cat-harness-tools branch claude/project-thread-8unp5j (183a511390) and lane-R5-N4-pending/l1fix.bundle for qou (two referenced.json records, private-store.json); then re-pin tools. Card open: cmsg_01H9cBvdoT3vcjHkS7QAyTqgJXJDoZMqrDPUxkQMXyigm1.

2026-12-26 18:00Z, lane R5-N4: paper PDF fails since 13:47Z because splitLongMath (cat-harness-tools pipeline/render-latex.ts) misprints unbraced fractions before a bracket; fix in lane-R5-N4-pending/frac-latex.patch, full paper build passes with it. Card for site and PDF repairs together: cmsg_01H9cBvdoT3vcjHkS7QAyTqgQRZJGza3U3QssME98RvKzD.

2026-12-26: brick 3 step 1 on PR #20162 (issue #20161): MurphyBlockCount.lean, H^{>λ} acts by zero on S(μ) when μ' ≤lex λ. Next: dimension count.

2026-12-26: brick 3 done on PR #20162 (head d2389b38b4d, ready for review): mem_idealAboveC_iff, H^{>λ} = sum of seminormal blocks with μ' >lex λ at generic q. Adds a reviewed base-ring exception for MurphyBlockSum.lean. Next: brick 4, S^λ ≅ S(λ').

2026-12-26 (R5-N1): qou-cl27 (Coleman, Besser-de Jeu Theorem 2.7) proved in Lean, checks clean, PR waits for the owner's card.

2026-12-26: brick 4 on PR #20223 (issue #20185): nonempty_cellModule_equiv, S^λ ≅ S(λ') at generic q. Waits on #20162 and on owner approval of its base-ring exception.

2026-12-26 (R5-N1): PR #20235 (Fulman 1.2) ready to merge; PR #20221 corrects the Ram, Wenzl and Fulman citations, merge asked on a card; cards open for the Besser and Coleman PRs.

2026-12-26 (R5-N1): Ramis-Sauloy Proposition 2.5 proved (qou-rs25), PR waits for a card.

2026-12-26 (R5-N1): merge approved by owner cards and PRs open: #20221 (citations, DR-2878), #20235 (Fulman), #20281 (Besser), #20282 (Coleman, after #20281), #20284 (Ramis-Sauloy 2.5). Next candidate: arxiv-math-0411505v2 theorem 2 (Garoufalidis-Loebl).

2026-12-27T00:33Z: R5-N4: site and PDF publish repair. Merged on owner cards of 2026-12-26 21:17Z and 2026-12-27 00:16Z: cat-harness-tools #2743 (LaTeX fractions) and #2745 (shared translation catalogue), folio-assistant-core #1024 (untranslated blocks in one pass), qou #20035 and #20299 (re-pin, private-store.json). Paper PDF run 52030984381 published 2,462 pages. The document step peaked at 13.3 GB before and 8.5 GB after. First site publish with the repair starts 01:13Z.

2026-12-27 01:20Z (R5-N1): PRs 20314 and 20235 wait for the merge manager. Yekutieli Theorem 7.2 and the Tran links are ready, owner card posted.

2026-12-27 01:35Z (R5-N1): PR #20336 opened (qou-yk72, qou-tr22) for the merge manager.

2026-12-27 (R5-N1): #20314 merged, qou-sw44 closed; Yekutieli Cor 7.5 proved, waiting for the owner card (qou-yk72).

2026-12-27: PR #20360 opened (Yekutieli Corollary 7.5).

2026-12-27: Specht form proved, PR #20369 (exists_rep_equiv_cellModule), awaiting exception approval.

2026-12-27: field exception of #20369 rejected by owner; ring-level route in PR #20376 (step 1 MurphyPoincareYoung done).

2026-12-27: ring-level Specht form proved in PR #20376 (exists_rep_equiv_cellModule, no Field); supersedes field PR #20369.

2026-12-27: R5-N1: PR https://github.com/litlfred/qou/pull/20458 (Rozansky Prop. 1.1) and PR https://github.com/litlfred/qou/pull/20459 (claim ids on five Morton and Hadji-Morton theorems already proved on main; comments only) are open.

2026-12-27: PRs #20375, #20416, #20458 and #20459 merged; beans qou-fm12, qou-gw31, qou-rz11 closed. Brundan Theorem 1.1 (qou-bos1): 16 ratchets clean, preflight pass, owner card open. Ramis-Sauloy Theorem 3.5 (qou-rs35): proved in Lean out of tree, axioms propext, Classical.choice, Quot.sound; repository checks next.

- 2026-12-27: McSpirit–Rolen Corollary 1.6 (a), commit 72f8508943 (local, patch in /mnt/project-files/cited-results/mcspirit-rolen-1-6): 16 of 16 ratchets clean vs 636d864766, KG-UPDATE PASS; decision card posted, waiting for the owner. Clause (b) and the quantum-modular half of (c) proved in scratch; the median-sum half of (c) in progress.

- 2026-12-27: McSpirit–Rolen Corollary 1.6, all three clauses proved: `mcSpirit_rolen_corollary_1_6`, commit adca6e12d0 on top of 72f8508943 (local, patches a and bc in /mnt/project-files/cited-results/mcspirit-rolen-1-6). Axioms propext, Classical.choice, Quot.sound. 16 of 16 ratchets clean and paper-preflight pass vs 636d864766, KG-UPDATE PASS, audit rung proved. One decision card for the whole corollary replaces the card for (a); waiting for the owner.

- 2026-12-27: Banica, Proposition 6.1 proved: `banica_proposition_6_1` over an archimedean ordered commutative ring, `CompactQuantumGroup.dim_le_and_amenable_iff_of_fusion` over ℂ with the reduced C*-algebra; `coamenable_of_comm` (commutative implies amenable, by polynomial growth); `coamenable_of_fusion_comm` is Corollary 6.2 with R+(C(G_q)) = R+(C(G)) as hypothesis. Commit 9fb9ec2e88 on ca1b1d8a31 (local; patch in /mnt/project-files/cited-results/banica-6-1). Axioms propext, Classical.choice, Quot.sound; 16 of 16 ratchets clean, paper-preflight pass, KG-UPDATE PASS, audit rung of proposition:6.1 proved. corollary:6.2 stays at rung extracted on purpose: for SU(n), Sp(2n), Spin(n) the isomorphism of fusion rules (Rosso; Levendorskii-Soibelman) is not in Lean. Waiting for the owner's card.

2026-12-27: PR #20376 merged (ring-level Specht form of quantum Schur–Weyl, exists_rep_equiv_cellModule).

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.



## 2026-12-27 16:02Z hourly lane check
- Open beans: 1,540. Open 'Formalise … provedIn' beans: 1.
- Merged since the last check: 20531, 20561, 20562, 20604, 20635, 20656, 20673, 20684, 20700, 20706, 20716, 20759, 20765, 20821. I closed the 25 beans those PRs carry.
- Open: 20499 (the definition-index regeneration) and 20839 (pnzy, the bundle and the closed 3-braid).
- No ready non-claude PRs.
- Lanes:
  - knot: k3dz
  - volume additivity: b5h9, plus the pnzy chirality card
  - Bloch/Borel: sn2q
  - so(N): sfbd
  - part 1: d61q
  - exposition: tm3c and mf2v
  - shell: holding until it asks

- 2026-12-27, lane R5-N1: PR 20911 (Masbaum 3.2) opened and handed over; Sauloy 4.1 proved, card posted; Murakami-Yokota limit corrected, checks running.

2026-12-27 (cited results): PR 20951 (Murakami-Yokota) merged as 85292dd065; PRs 20975 (Dimofte-Garoufalidis 1.10) and 20976 (Sauloy 4.1) opened; Shi 1.1 and 1.2 proved, card posted.

## 2026-12-31 — Verified Closed
Dec 14 milestone-backlog drain swarm concluded with `0/49` open children remaining; live coordination transferred to `qou-ho13` and `qou-hd30`.
