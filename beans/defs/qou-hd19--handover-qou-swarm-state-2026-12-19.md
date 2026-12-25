---
# qou-hd19
$schema: bean/1.0.0
title: '2026-12-19 swarm handover: per-thread status of the Dec 18 sibling wave (SM conditionals, three-volume reorg, base-ring and Module.End ports)'
status: todo
type: task
parent: qou-swrm
priority: high
tags:
    - handover
    - swarm
created_at: 2026-12-19T01:55:00Z
updated_at: 2026-12-25T17:22:00Z
related: [qou-h0v1, qou-hd05, qou-cohd]
---

The owner asked on 2026-12-19 01:39Z (verbatim): *"merge all green and ready. start handover work item and put link here. have siblings update handover every 20 minutes with their status."*

This bean is the handover work item. Every active thread keeps its own section in the shared status file
`/mnt/project-files/handover-2026-12-19/status.md` (project files) and updates it every 20 minutes.
The "Prepare swarm handover" thread folds that file into section 3 below about every 40 minutes, pushed straight to this beans branch.

## 1. Where to start (fresh session)

1. Read this bean, then the thread's own section in section 3.
2. Older context: qou-h0v1 (Dec 11 handover, environment lessons and sibling traps), qou-hd05 (Dec 5), qou-cohd (Dec 4).
3. Dec 18 restart map: `/mnt/project-files/sibling-restart-2026-12-18/restart-map.md`; in-repo review of main 12-01..12-17: `docs/audits/2026-12-17-main-review-2026-12-01-to-12-17.md`.

## 2. Standing state (from the coordinator, 2026-12-19)

- **Merging.** Owner tap Dec 18 14:23Z: the merge-management thread merges ready PRs until Mon Dec 21. Owner Dec 19 01:39Z: "merge all green and ready". Only that thread merges.
- **Owner-tap rule.** Axiom, core-definition and master-parameter changes (q₀, core axioms, constants like the Coulomb c) need the owner's own tap. "Ask before any math PR" (from qou-h0v1).
- **Proofs.** No empirical values in formal proofs, no fitting, never choose between alternatives by their miss. Only Lean with a human semantic equivalent. RH treated as open.
- **Dec 18 sibling wave.** One thread per SM conditional, each with the 6-step brief (physical statement, ≥2 math statements, catalogue of attacks, agents, deep literature search, ingest and attack all), plus prior-art tracking.
- **Volume structure** (owner, Dec 18 17:31Z): Vol I "Mechanics" (vacuum, braid interactions, models, 3D quantum geometry); Vol II "Elements" (definitions section, then the SM and the eightfold way for a reader with passing acquaintance); Vol III "Empirical Comparisons" (R = ℝ, cites the defining lemma, shows results).
- **Literature.** Threads that cannot fetch a paper post full bibliographic data in the project chat (owner, Dec 18 15:25Z).
- **Remount before KG checks.** Run `bash .github/mount-from-lock.sh && bun install && scripts/mount-fsh-guts.sh` before gen-block-jsonld / kg-update-check; ~140 nodes losing leanVerified/proofSketch means stale mounts, never commit that. Fix PR 15660 awaits the owner's tap.

## 2a. Restart, 2026-12-25 (supersedes the merge lines in section 2)

- The owner, 2026-12-25 12:56Z (verbatim): *"You are not merge manager at the moment. Anti-gravity is , so mark PRs as ready. Lots landed on main. Active swarm on F N tables and mass ratio for proton and electron. Review what has landed since you stalled to see what is relevant. To your siblings. Restart them. Keep them filled with open work items"*
- **Merging:** Anti-gravity manages merging now. This project's threads do not merge; they only mark their PRs ready for review.
- **Another active swarm** holds the N tables and the proton/electron mass ratio. Our threads do not start work there; they read what lands from it.
- **Stall:** this project's threads were stalled from 2026-12-19 (~03:00Z) until 2026-12-25 14:00Z. Status sections dated Dec 19 predate the stall; each thread rewrites its section after it reviews what landed on main and restarts.

## 3. Thread status (folded from the status file)

_Folded 2026-12-25T17:22:00Z. Sections written by the threads themselves; "not yet reported" means the thread has not written yet._

### QOU beans/PRs merge management (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Not merge manager (Anti-gravity merges). Conflicts resolved on 13447 and 15812; close card for 9 covered PRs (cmsg_01CLiYvjTLE97k3bqmy2GDQM4yS12sqVt5WBjT3H4DWxjv).
- In progress: post-merge checks after unplanned merges: build Lean of #19283, #19288, #19294 on main; run brane_tower and s5so3 if pyhecke_native builds; report what #13447 and #15812 would break on main.
- Still open from earlier: 14123, 15875; 13572 and 13512 to redo on fresh branches.

### Finish the Vol II and Vol III reorg (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRAEbqd7YEany5MsTpwemTi)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: PR 15741 merged; reorg finished, thread resolved Dec 19.

### Port the QuantumSl2 R-matrix chain to Module.End (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQvKrpcYVEbckn1Ke9QBu47)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Jimbo layer to Module.End (Carl tapped yes), bean qou-0vet. JimboBraidRep (#17838) gets a bridge.
- Open PRs, ready for review: 19286 (J1, Ř on V^{⊗n} as operators, Hecke action, bridge), 19302 (J2, E_i/F_i/K commuting with Ř, rhoGL/braidEnd bridges). 226-module cone compiles; no strangler crossing.
- J3 proved on operators over a ring (Jimbo action, weighted trace, append-a-site, partial trace, Markov trace family); in progress: kernel = trace radical over an ordered ring.
- Blocker: J4 (Weights, Jantzen, JimboGLWeyl; switch definitions) waits on Carl's card.

### Reorganise the paper into Mechanics, Elements, Empirical (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKggkD11bRotyAijenEeGpK)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: 15719, 19270 (maximal-torus block matches its Lean), 19276 (10 uncited forward edges dropped), 19280 (2 math blocks into Vol I; forward edges 125 → 112).
- Vol III predictions chapter queued with Anti-gravity.
- Blocker: card separating the 6 wording-only trefoil-electron blocks from the 2 computing ones.
- Remaining 13 forward edges: targets pinned by the matrix-use ratchet, or real citations.

### Write proof sketches out as full proofs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM15zeSnoe8yTZxTZcTDn9TF)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Bean qou-skf0. Merged since Dec 19: #15780, #15801. 42 sketches left, all on open conjectures or refuted Foth–Leitner results.
- Issue #18647 (SU(2) examples) rewritten.
- Open card cmsg_01CLiYvjTLE97k3bqmy2GDQMFK7Gd53obTESY2KAvL8GZg: say in the Q_β ladder block that its residuals hold only at z_C (at canonical z, c3 goes −2.07 → −974).
- 16:56Z card cmsg_01CLiYvjTLE97k3bqmy2GDQMYSH3TfmiVBUHc4HStFEx4v: promote "observability is section-independent" to a proposition (fixed base category) with Lean, or keep as conjecture.

### Attack the α_s conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLGRsLtP1yLEhpemwPL8Xe)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: 15575, 15494, 19243 (Deligne factor for gl2×gl3, over a field), 19248 (class not vacuous).
- Open cards: add the Deligne-factor theorem to N34 (cmsg_01CLiYvjTLE97k3bqmy2GDQM9x97EEp23GTDgcsdbrWXu2); extend the Dec 18 T3 admit to DeligneFactorInstance.lean and DeligneFactorDegenerate.lean or move them to T2 (recommended b). Then baseline entries + rulings row, or move; PR ready, no merge.
- 16:23Z: base-ring PR 19374 (now merged) edited DeligneFactorInstance.lean; when Carl answers the T3 card, build on that version and re-check the card's options. Thread paused (marked done) for session slots.

### Pull back N-table rows and test duals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMVHrJdA89o5iFzJLhDqhswX)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Fit audit PR #19244; ratchet fixes #19318 and #19316 (rename-drain fix and value-based measured-literal audit, warn-only), ratchet diff by the strangler hub.
- Quark-mass cross-check received: F2 is Selected/Fit; F19 into F2 only with 2k_4C = k_R stated as a premise; F11 counts as premise B.
- 15:56Z: Carl picked option 1 on card cmsg_01CLiYvjTLE97k3bqmy2GDQMGUz4UWR6hv17AQQXrJbGPF; the thread acts on it next.
- Note: N tables are also worked by another active swarm; this thread proposes changes only.
- #19344 carries the N43 edits (commit d0db0b2090f) with the rulings row. #19318 clean on all 15 ratchets; #19316 merged.

### Derive generations, chirality and mixing (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSmpN5twyjRDskrWVUZif8K)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: #15733. qou-jyhx Lean (mirror maps = weight-line swaps) on a pushed branch, b09a03bf31. F9/F10 audit /mnt/project-files/ckm-pmns-bits-audit-2026-12-25/audit.md.
- Blockers: two cards (qou-jyhx PR; the relabel).
- Since 15:05Z waiting for a session slot. Incoming lead from the stability epic: #13467's last premise holds exactly when colour S3 in S5 contains odd permutations (needs a Lean lemma).

### Upgrade Lean to 4.35 with Verso (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSvaGg5yrsbkZAZQuUybP8R)
_Updated 2026-12-25 ~21:50Z_
- Branch claude/lean-v4-35-verso-2026-12-11 (redo of #9400), head 8a5ed54a1d6 (round 49f), pushed. No PR yet.
- State: build pass 16 nearly done; it shows ~295 modules with their own errors (mostly new Dec 19–25 MathlibExt written against old Mathlib: Aut/End/Mod/Rep now structures, AddMonoidAlgebra coeff a field, Splits on mapped polynomial, Finsupp AddCommGroup instance lookup). Rounds 49d–49f fixed ~60 by hand plus ~80 by script. The six-strand bond case files need ~4–5 GB each and OOM when built together; they will be built one at a time.
- Next: finish the failure list, second full pass, Verso pilot, gates, PR ready for review (Anti-gravity merges).
- Blockers: target card cmsg_01CLiYvjTLE97k3bqmy2GDQMXMfTxnKoBZnUee3cosvcV4 unanswered (working on recommended v4.35).

### Derive confinement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCPiJP336ThR5SKDrfsHxRG)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15670 (Dec 19).
- Branch claude/confinement-string-tension-s6-2026-12-25 (head 44b3f93571): gap list /mnt/project-files/confinement-s6-2026-12-25/2026-12-25-confinement-remaining-gaps.md; first ring gap closed (ColourCharacterExpansionOrder.lean, sorry-free): with per-plaquette SU(3) channels the s-adic order is still 8·Rt·Rx, reached only by the flat fund/antifund disc. Non-cancellation of leading colourings stays a named hypothesis.
- Open: block-energy weight (#18930) vs twist weight (next); cancellation over ZMod 3; continuum limit (not ring-statable); colour W wiring blocked on the W epic.
- Blocker: PR card waiting on Carl.

### Derive the 41 ε-jet and truncation (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMK1aeHUHoMk7ve5LjcFMT4w)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15672 (Dec 19). Open, ready: build repair PR 19293 (namespace clash broke the 4₁ cut modules on main).
- Follow-up branch, bound K·N^(−3/2)(log N)^(5/2) beyond explicit N₀: window model error O(Wε²) through the 1/N cut theorem; fourOneD4Const ε ≤ 20000ε²; window sum of the bracket O(ε^(3/2)) relative.
- In progress: endpoint and moment-error terms with W ≍ √(N log N); then saddleWindowErr, tails, final statement.
- Blocker: no PR until Carl taps the card.

### Build rational associator tower forms, bean qou-rat8 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSxmsZzvnaHoFPYeozrd8Zx)
_Updated 2026-12-19 02:46Z_
- Merged: 13433 (degree-6 pentagon), 15548 (Lie-form degree-6 pentagon).
- Pushed, no PR: claude/assoc-u4-seven (AssocU4 7: hexagon + inversion for degree 6; ratchets clean). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMU3p8sEM7xftsRgukSuCkfr (rec: open now). A new math PR needs Carl's own tap.
- In progress: degree-8 pentagon (pentagon_nine_lie in U4 9) via sliced kernel checks (every check ≤4000 terms, fits 15 GB). Pipeline running sequentially in the container (/tmp/lie, q9.sh): substitutions 2 and 4 proved, 1 compiling (14/45 check modules; the container is reclaimed when this thread idles, so the run only advances while the thread holds a turn; resume with /tmp/lie/q9b.sh), then 0, 3, defect, final glue. Several hours.
- Sources backed up (container is ephemeral): /mnt/project-files/rational-associator-deg8-2026-12-19/ (generators g9/, gen9.lean, gen10d.lean, mk*.py, core L8 .lean files). Not yet in a git branch; goes under computations/rational_associator/even_natural/lean_probe/pentagon8_lie once the card is tapped.
- Blockers: none (PR waits on the card).

<!-- BEGIN flavour-conductor-7 -->
### Derive why flavour picks conductor 7 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRoXsWYXHvA6Ki3zw1UdVxy)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Rank-3 split and monodromy test in Lean, branch head 282e2a354 (card open).
- Claimed qou-8imb (EightfoldWay KG backfill, 122 modules): group 1 four flavour-module blocks (card), group 2 Sym² gate 3 modules (card), group 3 knot-holonomy screen 3 modules on claude/eightfold-kg-backfill-holonomy-routes-2026-12-25 (card).
- Blockers: four cards in thread.
- Next step: group 4 (StrangeDownRatio* or UqSl3*).
- 17:13Z: group 5 card (U_q(sl3) colour ribbon-twist blocks, 3 modules: Hecke + braid at q = t3, dim_q [3]_q, twist t8) cmsg_01CLiYvjTLE97k3bqmy2GDQMX6EMCU1aTbhXozuketM8VE.

### Prove the quantum plane is Noetherian (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJwSetK9DS7NM6aaGDyifK7)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- O_q(M₂) Noetherian work frozen at 9e948fca5f; Carl re-asked on one card naming everything in the PR.
- Stacked branch: U_q(sl₂) (repo presentation, any c) left and right Noetherian, pushed; strangler ratchets running.
- Found: the definition of a rigid dualizing complex (used for O_q(SU(2))) assumes Noetherian without saying so.
- Next step: U_q(sl₃) with root vector E₁₂ via the G-algebra route.

### Fix the muon anomaly sign and size (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBChvYbSSrjWgxNA7Db5wYw)
_Updated 2026-12-25 14:27Z_
- Goal: fix the sign and size of the one-cup lepton anomaly (gap item 2). Restarted Dec 25.
- Merged: 15646 (sign/size), 15653 (word artefacts; merged Dec 19).
- Open PRs: none yet.
- Done for now (waiting on Carl's PR card). Branches pushed: claude/muon-g2-classfn-delta (8f3898c6e61) and stacked claude/muon-g2-graded-cup-nogo (6534625f5ea): class-function no-go, δ alignment (per-cup refuted), V7 graded-cup no-go (bean qou-g2gc), V8 extra-strand no-go (bean qou-g2xs). Lean checks, no sorry.
- Review Dec 19–25: the landed g−2 files (QOUSubstrateWeakCurrentAndG2Bridge, PseudoscalarHLbLAndMuonG2Bridge, LandauLevels…Bridge) take 2πa = α as input; nothing derives or simplifies the one-loop sign.
- Next step: on Carl's tap open ONE PR from claude/muon-g2-graded-cup-nogo (contains both) and mark ready. Remaining: principled braid-breaking deformation, or a coupling-sign definition (owner).
- Blockers / owner cards: PR card (updated card, see thread).
- Files: /mnt/project-files/muon-g2-2026-12-18/ (V2, V4, V5, V6); memory /channel_private/muon-g2-attack.md.

### Drain the base-ring growth (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2k9CQVEm9FXhmmtNfxXD3r)
_Updated 2026-12-25 15:47Z_
- Goal: base-ring strangler (bean qou-stm1). Dec 25 restart: main 14f22fc358 has 28 grown entries (all owned by strangler-hub workers, see /mnt/project-files/strangler-hub-2026-12-25/main-crossings.md); 2414 field-class + 1404 field-tactic; baseline 556 files, exceptions 547.
- Merged (hub): 13459 13481 13499 13505 13588 13598 13627 15615 15752.
- Open PRs: 19312 (claude/base-ring-shrink-5-2026-12-25, head 46b5ec7993, --shrink of 69 stale counts, ratchet clean, ready, not merged).
- In progress: shards on phase 3 + the 194 uncarded exceptions (audit: /mnt/project-files/base-ring-drain-2026-12-11/exceptions-audit-dec25.md; PR 19301 by shard B, being reworked to tag them needs-owner-card). Split: A Core/MilnorK, MassTheory, QCalculus, small MathlibExt; B top-level MathlibExt + reasons for curve block; C BraidKnotOctonion (51); seminormal HTL (13).
- Next step: after Carl's card, finish 19301 accordingly; file one card for the QOU/MathlibExt finite-field curve block (RiemannRoch, Bombieri, CurveZeta, CurveRH, WeilLowerBound, ConstantField, Stepanov, HasseWeil).
- Blockers / owner cards: card cmsg_01CLiYvjTLE97k3bqmy2GDQMCcAkToTqf9oKEg2e1y4NQF (how to handle 194 uncarded exceptions; recommended: tag + drain in place).
- Files: /mnt/project-files/base-ring-drain-2026-12-11/ (brief.md, baseline-phase3.md, grown-a98a3c90e9.txt, exceptions-audit-dec25.md).

### Refresh Vol I translations in six UN languages (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDPohX33tTs7z824sDdZqA4)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: Vol I translation 13579 (Dec 24), math slips + Slot-totality fix 13603 (Dec 25), beans PR 19228 (start signal in qou-tc25), PR 19234 (qou-658f triage, 2 helpers internal).
- Translation pass waits for the source to settle (qou-tc25).
- Blocker: qou-658f blocks for ~45 proved modules wait on Carl's card.

### Shard the seminormal ring restatement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCjQZgvRNAyE5fk43TFZn9E)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Drain base-ring in Nuclear and Observations (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBmW4nYZDWdhPnCsqwxJvrV)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Exceptions audit (hub task): 284 new base-ring exceptions since Dec 19 (90 with an owner card, 194 without).
- PR 19301 (draft, head 72a7794026): route (b), the 194 stay as exceptions marked "needs owner card, not approved"; ratchet diff running, then mark ready. MassTheory thread asked to drain a share.
- In progress: shard-B group reasons for the curve block (RiemannRoch, Bombieri, CurveZeta, CurveRH, WeilLowerBound, ConstantField, Stepanov, HasseWeil) and top-level MathlibExt, for one card to Carl.

### Map what of the SM is derived and conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDCVtGWfTKe7TBMMVXvcoqa)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: PR 15446 merged: quark masses Conditional on two named conjectures with Lean classes; Γ_p = 0 Conditional on baryon-number superselection. Thread resolved Dec 19.

### 5₂ Kashaev: algebraic route and horn split (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEQBbwcwBiFW8e4cUVZro7E)
_Updated 2026-12-25 15:23Z_
- Goal: unconditional 5₂ Kashaev growth rate via the horn split; last open input is bean qou-sq52 (S = Σ(ζ;ζ)ₙ² polynomial growth). Since qou-kzs1 (Dec 22) proved |K_N| ≤ 4N², the boundary lemma rests on qou-sq52 alone.
- Merged: 13451, 13541, beans 13526, 13562, 13595.
- Open PRs: 19292 (beans only, base cat/cat-harness/beans, branch claude/bean-sq52-kzs1-cycle-2026-12-25, ready for review): kzs1 cycle method vs the square sum.
- In progress: none unpushed. Finding: the square-sum analogue obeys a second-order q-difference equation whose transfer products grow like e^{0.3N}; no first-order variant found.
- Next step: look for a conserved bilinear form explaining the small monodromy, or the analytic route (quantum modularity of the sum of tails).
- Blockers / owner cards: none. Any math PR needs Carl's tap.
- Files: /mnt/project-files/handover-2026-12-11/52-kashaev-algebraic.md; memory /channel_private/five-two-boundary-strange.md.

### Mine new main merges and restart siblings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNWRoRFodmKnYnqJJonVLRz)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: Thread resolved Dec 25 14:09Z. Dec 25 restart map is /mnt/project-files/sibling-restart-2026-12-25/restart-map.md.

### Finish producer PRs and triage stale drafts (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM88CykpyecpTmw6cDLtzbHy)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- #13530 aether rename merged 14:41Z. #14977 merged with main, ready.
- Card to close #15908 and #15907 (scorecard check passes on main).
- #12881: Lean restated over an ordered ring, pushed ecf8488277; strangler run going.
- #13533: newest main merged (Riley part already on main); compiling its 27-module then 640-module cone.

### Narrow the mass tower's unknowns (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMGg2ucap8MzKjeTRWwRNd2e)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Restart map: N20 retired into N36; N18 held by two Anti-gravity workers; U-mes waits on Carl.
- PR 19226 (unknowns ledger refresh), ready for review. q* ≈ 1.5733 argument checked: no measured input. Issue 18677 closed (done by PR 18679).
- PR 19233 (issue 16232 least-action test, preregistered, exact), ready: agrees with fewest crossings on gluon stabilisers and positive bonds; disagrees on the full photon alphabet (V₅V₄ vs σ₅²), consistent with the positive-words conjecture.
- Blocker: card in thread on recording this in the conjecture's evidence note.

### Restate QU blocks in the vacuum-ring formalism (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMP14c4LvqmpkNsgGJyKHdU3)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: PR 15706 merged (Axiom 3(b), Vac(V) Noetherian, as a Lean field, with fibre-rank ≤ 2 corollary). Thread resolved Dec 19. Left alone on main: a duplicate entry in the reference order list; two Heckenberger–Schmüdgen bib entries with no source file.

### Keep every strangler closed (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Held PRs merged except 14220 and 14123 (owned elsewhere). 14 strict ratchets on main: 8 red, 228 findings (map in project files).
- Merged today: 19275 (owner-carded admits in baselines, 174 findings), 19310 (drain-only shrink), 19289 (6 new T3 modules to T2).
- In progress: B small crossings at source; D restate SketchSpecialCases, ModularLevelWeight, QuartetSingletClosure over a ring; E LocalCocycleTransport debt 6 → 5; F ratchet-diff base tree missing computations/ (false nonexact crossings), fix verifying; G ratchet diff on #19318 and #19316 (fit-audit ratchet fixes).
- Checked #19253 (strangler-dodge gate). DeligneFactorInstance routed to the α_s thread.
- Blocker: cards to come on field-by-nature files and Burau ×3 / Riley.
- Fit-audit ratchet PRs: #19318 clean on all 15 ratchets; #19316 merged, touches only the warn-only measured-literal baseline.
- 16:52Z card cmsg_01CLiYvjTLE97k3bqmy2GDQMRJAax6pAuvs8fqx3RMTMea: gb-residue-spectral-sum claim 2 (Lean takes the mass identity as hypothesis, recommended / corollary / formalise).

### Derive eightfold flavour SU(3) and GMO (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLE75JZU3zCK6F5vtCpMtK)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15614 (T6 from the definitions, SL2 case of T4, PSL(2,7) data ring-first), Dec 24. S1 follow-on finished.
- Next item claimed: GMO sign bean qou-4065. Tension found (comparison only, nothing adopted): the Dec 19 tap (N26 positive words + root q > 1) with the core Hecke convention gives Λ above Σ⁰ in every flavour order, opposite to the measured order.
- Branch claude/s1-octet-register-reading-2026-12-25 (MurphyOctetRegisterReading.lean): sign of (Σ⁰ − Λ)(Ξ − N) depends on orientation alone. Caveat: assumes flavour 3 braids at the aether q.
- Blocker: card in thread on opening the PR.

### Drain work items on epics (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMU47ccjexRvGY3tN92eUPcU)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Today: beans reviewed, work list /mnt/project-files/sibling-restart-2026-12-25/open-work-items.md, epics q6ji and lfe3 closed, 6 beans closed, PRs 19242 and 19317 merged (assertion ratchet green; qou-tz14 done).
- In progress: qou-dr25, find the input change behind each of the 4 failing producers (stale witness or broken claim).
- Next step: regenerate stale witnesses in a ready PR; any broken claim goes on a card; refresh the work list.

### Derive electroweak hypercharge and Higgs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2Ao55dNgJ4x7smDfKxoNAD)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: ledger fix PR 19264 (vev sign ledger).
- Finding: nothing on main derives W/Z mass from the Jucys–Murphy word; its "Higgs covariant derivative" label no longer holds (F16 row, SM ledger row 21, comparison rows 21–23, Lean Sm36HiggsChainOrder, #19212's ρ₀ = 1 is an assumption). No content edited. Yukawa use unaffected.
- Blocker: PR card in thread now names ChiralProbeSplit as the premise.

### Attack the electroweak vev conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCsVrbmem1o7nHSeD747jDi)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: Thread resolved Dec 19. Its VevDoubletLoopClosure work (15721) is contained in PR 15736 (which main now covers; see merge-management close card).

### Settle the deuteron reading and sign bits (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMG7pEhHUDwhof5z1oCBMFDu)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Decide whether T3 is a line or a state (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMMzEaPkPD3vtqEgn8Z5x9pF)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Branch claude/tl-loop-weight-cocycle-2026-12-25: Lean proves the loop-weight derivative Φ(d₁,d₂) = Lδ^{L−1}d₀ is a Hochschild 2-cocycle over every comm ring (Lopatkin Prop 18.1); fair-use library entry for arXiv:2611.04022 (unrefereed, declares AI assistance).
- Blocker: card in thread on the cited block and PR.
- Next step: when Φ is a coboundary for TL₂/TL₃ (unit criterion, explicit ψ), shared with the Koszul-dual thread; general-n via quantum integers.

### Strangle hyperbolic volume modules (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJFUZX46Zy8Loyej51ox9kg)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Branch claude/bar-parity-binding-half merged with main, pushed. Two earlier cards still open for Carl.
- Batch 6 (modules no open PR touches): three Bloch-rigidity lemmas (cone 55/55), iz-sum lemma over any ring (cone 356/356).
- In progress: baseline, ratchets, KG; then open the PR as ready. Residue: 113 debt over 38 modules.

### Attack the strong CP θ̄ conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJFqLSoAgTiozXnDyDf6mKR)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: 19366 (strong-CP Lean lemmas: texture, radiative, framing), 19373 (claims audit). Earlier: PR 15655 read; Schur part dropped; J = 0 on Bring confirmed.
- Only open item: card on fixing the paper blocks the audit flags.

### Restate seminormal rep over a ring (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMR34GkCvSs2Lmbouj6vniq2)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- HTL + QuantumSl2 share. LinkDiagramRing Module.End port already on main.
- Cleared leftovers: Branching 5→1, WenzlVanishing 3→1, SymmetrySignAmGm 5→3, two field_simp gone (−11 markers).
- In progress: building the 168-module affected cone; then ratchet diff + KG check, PR marked ready, one line to the hub.
- Hub reminder for batch 11: merging [Field] sections counts only with field-form bridges next to a ring restatement in the same PR (no-binder-fold ruling, baseline-phase3.md).

### Lean the volume, spectral-sequence and faithfulness leads (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNYWtJf7KNWNYRpz8XPwsnQ)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Branch stacked on PR 13533: Vol(M_V) = 2·Vol(4₁) with no hypotheses. Corollary without the 4₁ hypothesis builds; m203 gluing data checked exactly over ℤ[ω] (4 tetrahedra, 16 face pairings in ΓV, 4 degree-6 edges, 2 cusps); reach paths for the 16 Schreier generators.
- In progress: Lean algebraic core (gluing, pairings generate ΓV); then Poincaré conditions over ℂ, m203 domain instance, final theorem.
- Next step: gates, then a card for Carl before any PR.

### Diagonalise the ΔN=2 deformed oscillator (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSLhX5hiVyU4oYqBcycPVLe)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- qou-dn2m marked completed (stage 19 recorded). Now bean qou-11j1: LN pairing at its fixed point (preregistered).
- Fixed-point LN behind a switch in both arms; reference reproduces stage 19. Outcome (b): production Q_β 1009 moves −0.016 points, Q_α (A < 150) +0.027; c1bP Q_α (A < 150) −0.22, Q_β median −0.022; N = 82 closure entries only creep toward zero gap.
- Ready PR #19396 (measured-literal audit on the stage-19 probe).
- In progress: window scan ±8…±16 (diagnostic, ~2 h).
- Next step: card to Carl, replace fixed step counts with the fixed point in production?

### Prove the n = 2 Koszul dual ranks (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2BnWr1Lgbwtoj9eJkZAruF)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Bean qou-kzcn (cup algebra Koszul at every n). Route card cmsg_01CLiYvjTLE97k3bqmy2GDQMBpbobTuouDeR1FHQsCnsUu.
- TL HH² item: main already has it; claim released.
- Token-free rework (side branch): word-basis exactness moved into MathlibExt; RingQuot-basis bridge in the baselined SplayIntegration file; QOU file ring-level with no Module/LinearMap tokens. Compiles, axioms clean; ratchets against main running.

### Pull back N43 and N63's cut (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM7H2DFJkVNd1J7xwUJ1EACQ)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Done: thread resolved 16:14Z. qou-s7z2 (WenzlTowerStep at the Markov trace over TL_n) proved; Carl picked option 2 at 15:57Z. Both N43 edits carried in #19344 (commit d0db0b2090f) by the N-table pullback thread, with the rulings row naming the tap.

### Ingest the H2 binding papers (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKn8ig4kdYrzoCMkstHjZeH)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Branch claude/pain-fixed-n-occupation-lean-2026-12-25: Pain fixed-N filling result in Lean over a comm ring (no sorry); library re-searched.
- Citation sweep on the same branch: posted full bibliographic data for four papers it could not fetch (Jones 1987 Annals; Kassel, Quantum Groups GTM 155; Jimbo 1986 LMP; Bergman 1978 Adv. Math.); GMOR and Neumann–Zagier citations checked fine.
- Blocker: PR card in thread.

### Explain the meson genus and α/π scale (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBs1fdjJyLrN5ezZFMF8nJv)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- PR 19322 opened (three results incl. p-weight grading on R[p, p⁻¹]); coordinator asked to set it to draft unless a Carl card covers it, and to post a card naming its results.
- Blocker: wiring card (route the producer's π through one realisation step).
- Next step: does the period-weight grading force the π^(−L) weight per loop from the trace, or is it a normalisation choice? Prove it or name the deciding definition.

### Drain Vol III–VI completeness findings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM9uM1GwQojJ6qdYNJvTMbuY)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Vol III–VI front drained. Picked bean qou-rdid: six-port W6 conjecture retired by Carl's Dec 4 card but still printed in Observations.
- Blocker: card in thread (move it to fsh-guts?).
- Next step: next unclaimed QA/proof item from /mnt/project-files/sibling-restart-2026-12-25/open-work-items.md (claim it there).

### Prove rank G equals rank Lie G (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM9kdjKbtBsDjgaNvFNGb1cD)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Main (#18897, #18899) now proves the ring-level form for types A–D, torus self-centralizing.
- PR 15656 left as draft (on Anti-gravity's hold list); only new parts: LieAlgebra.rank = n−1, l, l for 𝔰𝔩ₙ, 𝔰𝔭₂ₗ, 𝔰𝔬₂ₗ, and the RankGroupEqRankLie class.
- Blocker: card in thread, rebase the two new parts or close 15656. No open type B or char p beans.

### Drain base-ring in Core and Bring surface (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKsH4JoxmqVumtSSZdmuz6F)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Paused 16:20Z for the session limit (thread marked done).
- Merged: 19272, 19304, 19319, 19374. PR 19297: main merged in to clear a baseline conflict; ready again.
- Triage of the 51 audit files done; 14 PL exceptions written to the shard C list.
- Batch 21 and the SymPowerModel draft pushed; unfinished files listed in /mnt/project-files/sibling-restart-2026-12-25/open-work-items.md for the restart.

### Delay bra-ket notation in the paper (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEK7KQ9Qj2ti1ioXTckdSXY)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Milnor clarity drain: climax chapter, Aether chapter, conjecture-status sweep done (cards posted).
- In progress: rerunning the named-hypothesis scan with full-name lookup (brane-tower Lean already exists and matches the prose); correct the audit and withdraw any card built on a false positive.
- Next step: brane-tower decay Lean on a branch (the prose's two-line proof, no extra hypothesis), then the next chapter.

### Attack the quark mass conditionals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMTGWQVVSWXNC76SDquccfNv)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15476 (Dec 19), k_R = 14 audit PR 19238, Premise B audit PR 19239.
- Open PR: 19250 (beans for the findings).
- Result (analysis only): down-sector re-run with b–τ at M_U and left–right running, k_R 1–21, no arm picked: m_b(m_b) 5.55–5.60 GeV in every arm (32–40% above PDG); m_s 91–210 MeV by GJ arm. Report /mnt/project-files/quark-mass-conditionals-2026-12-18/A3-rerun.md.
- Found: producer still uses SM-only running and hard-codes k_R = 14. F2/F11/F19 check handed to the N-table pullback thread.
- Blocker: card in thread on bringing the producer in line (left–right stage).

### Fill in Lean for the Vol drain beans (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2DhK3JvrJkFw3bxDzK13qh)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- #15481: main merged in; duplicate Hoefsmit item dropped (main proved it).
- qou-11n7: new ribbon-trace proposition proved, conjecture narrowed (branch W6). qou-tduc: Graver / Gröbner-fan counts proved in Lean (branch W7).
- In progress: free disk, rerun strangler on W4, W6, W7.
- Next step: independent review of W6 and W7, open PRs, mark ready.

### Plan zero-fit molecular benchmarks (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMWLSyN15wWWoKdeyKDnhrFX)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Branch claude/fine-structure-zf1b-2026-12-25: hydrogen fine structure in Lean; the three Pauli terms sum to a j-only term, giving 2S₁/₂ = 2P₁/₂ and n = 2 splitting α²R/16 (main had these as hypotheses). Named inputs: Pauli terms, Kramers expectation values, spin ½.
- Graphene file trimmed to what is new (exact linear band at the Dirac point, exact angle average ½); main had the golden-rule algebra since Dec 21.
- Blocker: card in thread on opening the two PRs.
- Next step: strangler check on the branch; derive ⟨1/r⟩, ⟨1/r²⟩, ⟨1/r³⟩ algebraically (Kramers recursion over a ring); then next no-fit rung.

### Derive q-Askey spectrum on the quantum plane (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM7QmXQVtRbP59Wp75cyQEzu)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- q-Krawtchouk branch, in Lean: distinct eigenvalues λ_x − λ_y = (q^(N−2x) − q^(N−2y))(1 − c·q^(2x+2y−2N)); Christoffel–Darboux, orthogonality, norm U_N(λ_x)·∏(λ_x−λ_y); eigenvectors independent under unit gaps and norms.
- Open: closed form for U_N(λ_x); spanning over a ring. Next: identify the polynomial in mc_entry.

### Derive colour rank from a Noetherian colour ring (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKZcodfa1DnfroabewZixC2)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Colour Hecke branch: main merged (clean). Lean: the colour ring of the q-form is quantum 3-space and left Noetherian (sorry-free, pushed). Split agreed: 3×3 quantum matrices belong to the quantum-plane thread.
- In progress: strangler ratchets on the merged branch.
- Blocker: card in thread on dropping "Koszul" from clause 4; PR waits on it (math PR).

### Attack the sin2θ_W(M_Z) conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMMNQxzjSCVnK9L2JrTh3Hj9)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: #15474 (Dec 20).
- Landings: N12 W/Z carrier-mass Lean, N5–N26–N32 orientation lock, DGG+GS Sirlin M_W. The lock is the N32 root; the W/Z mirror-word bit is separate and unfixed (κ̂ route gives 0.179 vs 0.231 if W/Z shared N5's bit). /mnt/project-files/sin2-thetaw-2026-12-18/orientation-2026-12-25.md
- Blocker: card in thread on the row wording (bean qou-3run).
- Next step: bean qou-mr0u (derive M_R/M_U) if unclaimed.

### Drain base-ring in MassTheory (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMWvuYxUKQPMjzKs3feszmQP)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Paused for session slots (marked done). Merged: batches 9–10 (#19266, #19308).
- PR #19356 (MilnorK certificates, −11) set to draft until #19301 merges. Other #19301 files triaged; hub takes 25 to one card.
- On resume: retarget #19356 to main and mark ready; restate QPartialFractions on ring Lagrange (PR 13553). Resume item in open-work-items.md.

### Separate charm from strange in the quark labels (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPsrGeCq3xiqwr53CTJMrMx)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: 15486, 15499, 15513. Lean τ renames already done by PR 15838.
- Branch claude/tau-t26-analogues-2026-12-25: τ = T(2,6) versions of five results (five Lean files compile); every e/μ/τ invariant is a function of linking number; Koide at q = 1 holds; framed-norm ordering e < τ < μ.
- Branch claude/charm-strange-round3-2026-12-25: A₄ route dead; no tried route separates charm from strange without a new object (flavon or more doublets).
- Blocker: card in thread on opening the τ PR (math PR).

### Close the n–p splitting conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM6h9DfKR8iiFfcanwQPVev3)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: 15489 (Dec 19), 13468 (Dec 20), 19230 (N26 Markov n−p difference = −h/(2q) × γγ clasp ratio). All PRs from this thread on main.
- In progress: derive the per-state divisor (Carl's "derive the count" tap). First check: K-density trace difference per proton is −4u + 8u² (−34 % at q₀), so not the mass split in the same unit.

### Add Selberg trace and Ruelle zeta to Lean (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPB9FzAdSv2LDowYXsK4ztg)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Working on bean qou-6hun: paper blocks for Bring modules with no block. Three cards in thread (reviewed; overclaims removed).
- In progress: batch 2 on the same branch; the one card will be updated to name the whole set (one tap). Freeze and new branch after Carl taps.

### Close the α_EM two-loop conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2jEqf2ph3m5wnBGurWSHFn)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Thread marked done 15:44Z. Merged: 13466, 15463, 15469, 15473. Bean qou-mdri completed; qou-cuye (Form B) stays open.
- Result: all four two-loop premises settled as definitions (or, for D, the old Φ premise). A: tr(𝒟²) is linear in curvature, the quadratic term sits in tr(𝒟⁴) (same gap as issue #18808 q1). C: with N64's spacing the plane sum is not Li₃ (long-wavelength reading only, no Lean). B: photon's two polarisation lines give one thermal mode (Lean).
- Audit docs/audits/2026-12-25-alpha-em-premise-b-photon-mode-count.md on branch claude/photon-modular-mode-2026-12-25; PR card open. Deriving c₂ needs Carl to add one premise to the paper. No other unclaimed α_EM item.

### Derive the 12 in the proton mass formula (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMUs7qQaShkduxygujCnZ3zJ)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Landings read: ProtonConstantNoGo, #18780 exact-integer probe, #19202 census. W7 and W11 stay with Anti-gravity.
- Merged: PR 19227 (colour-theta reading, audit + exact probe). Stale Dec 18 cards withdrawn.
- Blocker: card in thread on the Lean class for the colour-theta reading (why θ(1) multiplies m_e).

### Derive the Dirac operator follow-ups (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKkgenjMsNSNKfdXHECCNLo)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Merged: #13449, #13521 (Dec 24). #13490 and #13527 replayed onto main (89aca7d4e, 913c8292b); qou-vor4 proved on main by #17149.
- Blockers (Carl's own tap): close card for #13490/#13527 (cmsg_01CLiYvjTLE97k3bqmy2GDQM8M1QiEkqPRtP7v2ZpZNHGg); Leibniz math-PR card for qou-dmte step 3 (cmsg_01CLiYvjTLE97k3bqmy2GDQM1GChMizNdVXEXsMGcbPUA1).
- Next step: build the Leibniz predicate on CategoricalConnection (bridge to ModuleConnection.IsDerivation, matrix instance) once tapped.

### Run the stability epic on SM and 8-fold gaps (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMF6cjGgK4wzi9tki9UWiGvP)
_Updated 2026-12-25 17:21Z, taken from the thread's own posts by the handover thread_
- Every SM/8-fold PR from Dec 18–24 merged (through #15733). Epic state: /mnt/project-files/stability-sm-8fold-2026-12-04/status-2026-12-25.md
- Blockers: three branches wait on cards: S1 octet sign, S3 colour level 3, S5 CKM ladder.
- Lead sent to the generations thread: #13467's last premise holds exactly when the colour S3 in S5 contains odd permutations (character check, H¹(Bring) = 2·(std⊗sgn)); needs a Lean lemma.
