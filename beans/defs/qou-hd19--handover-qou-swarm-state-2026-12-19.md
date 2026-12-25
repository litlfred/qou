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
updated_at: 2026-12-25T15:14:00Z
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

_Folded 2026-12-25T15:14:00Z. Sections written by the threads themselves; "not yet reported" means the thread has not written yet._

### QOU beans/PRs merge management (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: bring conflicted PRs up to date (no longer merge manager; Anti-gravity merges).
- Done: 13 small PRs checked (8 covered by main, 4 still missing work, #14220 held); conflicts resolved on 13447 and 15812, both pushed and ready.
- Open cards: close 9 covered PRs (14426, 15736, 15768, 15825, 15844, 15854, 15900, 15936, 18823), card cmsg_01CLiYvjTLE97k3bqmy2GDQM4yS12sqVt5WBjT3H4DWxjv.
- In progress: resolving 14123 (Pieri photon shift) against main.
- Next step: 15875 (r* convention C, retired c3); recommend redoing 13572 and 13512 on fresh branches. 16069 almost covered.

### Finish the Vol II and Vol III reorg (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRAEbqd7YEany5MsTpwemTi)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: PR 15741 merged; reorg finished, thread resolved Dec 19.

### Port the QuantumSl2 R-matrix chain to Module.End (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQvKrpcYVEbckn1Ke9QBu47)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (refused at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: the Jimbo layer, per its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; mark finished PRs ready.

### Reorganise the paper into Mechanics, Elements, Empirical (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKggkD11bRotyAijenEeGpK)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15719 (empirical numbers out of Vol I), Dec 19.
- In progress: restating the maximal-torus block to match its Lean (review passed, Lean builds; ratchet, then PR).
- Next step: review landings since Dec 19 in this area; take the next open bean.

### Write proof sketches out as full proofs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM15zeSnoe8yTZxTZcTDn9TF)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: bean qou-skf0, sketches to full proofs.
- Merged since Dec 19: Lean-bridge #15780 (Dec 24), E5.2/E5.3 errata #15801 (Dec 20).
- 42 sketches left on main; all depend on open conjectures or the refuted Foth–Leitner results.
- In progress: issue #18647 (five SU(2) examples rewritten, energy remark fixed, topological mass example moved to the Recycle Bin): checks, independent review, push.
- Next step: card to open the PR.

### Attack the α_s conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLGRsLtP1yLEhpemwPL8Xe)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: 15575 (Deligne-factor core), 15494, 19243 (Deligne factor for gl2×gl3 families, over a field), 19248 (class not vacuous). Two-loop Φ/W₋₁ proved elsewhere (qou-nm1o).
- Open card: add the Deligne-factor theorem to N34 (cmsg_01CLiYvjTLE97k3bqmy2GDQM9x97EEp23GTDgcsdbrWXu2).

### Pull back N-table rows and test duals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMVHrJdA89o5iFzJLhDqhswX)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Fit audit PR #19244 found external-formula-ratchet.py (#19120) drains on renames; value-based patch draft at /mnt/project-files/ntable-fit-audit-2026-12-25/ratchet-fix.patch (flags 261 files vs 11).
- Strangler hub's answer: separate scripts/measured-literal-audit.py as a warn row, reuse CODATA/AME2020/PDG/IAU registries; minimal rename-drain fix in its own PR first.
- Quark-mass cross-check received (/mnt/project-files/ntable-fit-audit-2026-12-25/from-quark-mass-thread.md): F2 is Selected/Fit; merging F19 into F2 only with the evenness premise 2k_4C = k_R stated; F11 counts as premise B.
- Note: N tables are also worked by another active swarm; this thread only proposes changes.
- Next step: the two ratchet PRs, then the F2/F19 edits together.

### Derive generations, chirality and mixing (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSmpN5twyjRDskrWVUZif8K)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: #15733. Landings: CKM bridges 1 and 2 closed by another lane (#17140), three-plus-one stabiliser table (#15808), Majorana scale routes (#15949); stale Majorana card withdrawn.
- qou-jyhx: Lean proves mirror maps of the quantum plane are exactly the weight-line swaps (no sorry, ratchets clean), branch pushed at b09a03bf31.
- F9/F10 audit: framing bit k = +1 neither derived nor data-chosen; w₂₃ = 0 excluded by data, not derived; rows overstate both. /mnt/project-files/ckm-pmns-bits-audit-2026-12-25/audit.md
- Blockers: two cards in thread (PR for qou-jyhx; the relabel).

### Upgrade Lean to 4.35 with Verso (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSvaGg5yrsbkZAZQuUybP8R)
_Updated 2026-12-25 14:25Z_
- Branch claude/lean-v4-35-verso-2026-12-11 (redo of #9400), head f65f3103449 (round 48q), pushed. No PR yet.
- State: all pass-12 library failures fixed through 48q. Main moved ~12,000 commits / 17,000 Lean files since Dec 19 (still on v4.24); merging main now, which reopens porting.
- Next: Carl picks the target on card cmsg_01CLiYvjTLE97k3bqmy2GDQMXMfTxnKoBZnUee3cosvcV4 (recommended: keep v4.35); meanwhile merge main, rebuild, fix, gates, PR ready for review (Anti-gravity merges).
- Blockers: target choice; disk 7 GB free.

### Derive confinement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCPiJP336ThR5SKDrfsHxRG)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15670 (Dec 19): Wilson-loop area law, gluon screening, strong-coupling term.
- Blocker: waiting for a cloud session slot (account at its concurrent-session limit).
- Next step: check landings since Dec 19, then the minimal-surface count for the 4D leading term.

### Derive the 41 ε-jet and truncation (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMK1aeHUHoMk7ve5LjcFMT4w)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15672 (⟨4₁⟩_N to order 1/N at every level), Dec 19.
- Follow-up branch (main merged, no overlap): error ≤ K·N^(−3/2)(log N)^(5/2) beyond an explicit N₀; window must grow like √(N log N).
- In progress: threading fourth-derivative bounds through the window chain; then endpoint and moment-error terms, tails, final statement.
- Blocker: no PR until Carl taps the open card.

### Build rational associator tower forms, bean qou-rat8 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSxmsZzvnaHoFPYeozrd8Zx)
_Updated 2026-12-19 02:46Z_
- Merged: 13433 (degree-6 pentagon), 15548 (Lie-form degree-6 pentagon).
- Pushed, no PR: claude/assoc-u4-seven (AssocU4 7: hexagon + inversion for degree 6; ratchets clean). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMU3p8sEM7xftsRgukSuCkfr (rec: open now). A new math PR needs Carl's own tap.
- In progress: degree-8 pentagon (pentagon_nine_lie in U4 9) via sliced kernel checks (every check ≤4000 terms, fits 15 GB). Pipeline running sequentially in the container (/tmp/lie, q9.sh): substitutions 2 and 4 proved, 1 compiling (14/45 check modules; the container is reclaimed when this thread idles, so the run only advances while the thread holds a turn; resume with /tmp/lie/q9b.sh), then 0, 3, defect, final glue. Several hours.
- Sources backed up (container is ephemeral): /mnt/project-files/rational-associator-deg8-2026-12-19/ (generators g9/, gen9.lean, gen10d.lean, mk*.py, core L8 .lean files). Not yet in a git branch; goes under computations/rational_associator/even_natural/lean_probe/pentagon8_lie once the card is tapped.
- Blockers: none (PR waits on the card).

<!-- BEGIN flavour-conductor-7 -->
### Derive why flavour picks conductor 7 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRoXsWYXHvA6Ki3zw1UdVxy)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Landing #16010: W as SU(2)₄ → SU(3)₁ local module is the k = 4 twin of this thread's k = 5.
- In progress: Lean the split (rank-3 even part: k = 4 condensable boson → colour W, or k = 5 no invertible → flavour conductor 7).
- Next step: card to Carl before opening the math PR; then next unclaimed bean.

### Prove the quantum plane is Noetherian (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJwSetK9DS7NM6aaGDyifK7)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Bean qou-oqm2. Main merged and reviewed.
- Done (sorry-free): skew Hilbert basis theorem for filtered shifts; O_q(M₂) PBW basis; O_q(M₂) left and right Noetherian.
- In progress: rebuild dependents, axioms check, strangler ratchets.
- Next step: card to Carl before opening the math PR.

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
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Refresh Vol I translations in six UN languages (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDPohX33tTs7z824sDdZqA4)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: Vol I translation 13579 (Dec 24), math slips + Slot-totality fix 13603 (Dec 25), beans PR 19228 (start signal in qou-tc25), PR 19234 (qou-658f triage, 2 helpers internal).
- Translation pass waits for the source to settle (qou-tc25).
- Blocker: qou-658f blocks for ~45 proved modules wait on Carl's card.

### Shard the seminormal ring restatement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCjQZgvRNAyE5fk43TFZn9E)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Drain base-ring in Nuclear and Observations (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBmW4nYZDWdhPnCsqwxJvrV)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Map what of the SM is derived and conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDCVtGWfTKe7TBMMVXvcoqa)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: PR 15446 merged: quark masses Conditional on two named conjectures with Lean classes; Γ_p = 0 Conditional on baryon-number superselection. Thread resolved Dec 19.

### Prove the 52 Kashaev asymptotic algebraically (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEQBbwcwBiFW8e4cUVZro7E)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: machine could not start at 14:03Z (session limit); coordinator asked it to retry at 14:35Z.
- Next step: bean qou-sq52, per /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; a new math PR needs Carl's card first.

### Mine new main merges and restart siblings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNWRoRFodmKnYnqJJonVLRz)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: Thread resolved Dec 25 14:09Z. Dec 25 restart map is /mnt/project-files/sibling-restart-2026-12-25/restart-map.md.

### Finish producer PRs and triage stale drafts (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM88CykpyecpTmw6cDLtzbHy)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- #13530 aether rename rebuilt on current main (601 files), KG passes, strangler check running.
- #13533, #14977, #15481 merged with main (none superseded; #13433 already merged); strangler checks running. #13533's Riley quaternion file adapted to main's API (not compiled here).
- In progress: 12881, merging main (vendored isotope data).
- Next step: push, mark finished PRs ready; next unclaimed bean.
- Note: #13533 and #15481 are also touched by the leads and fill-lean threads.

### Narrow the mass tower's unknowns (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMGg2ucap8MzKjeTRWwRNd2e)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Restart map: N20 retired into N36; N18 held by two Anti-gravity workers; U-mes waits on Carl.
- PR 19226 (unknowns ledger refresh), ready for review. q* ≈ 1.5733 argument checked: no measured input. Issue 18677 closed (done by PR 18679).
- PR 19233 (issue 16232 least-action test, preregistered, exact), ready: agrees with fewest crossings on gluon stabilisers and positive bonds; disagrees on the full photon alphabet (V₅V₄ vs σ₅²), consistent with the positive-words conjecture.
- Blocker: card in thread on recording this in the conjecture's evidence note.

### Restate QU blocks in the vacuum-ring formalism (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMP14c4LvqmpkNsgGJyKHdU3)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: PR 15706 merged (Axiom 3(b), Vac(V) Noetherian, as a Lean field, with fibre-rank ≤ 2 corollary). Thread resolved Dec 19. Left alone on main: a duplicate entry in the reference order list; two Heckenberger–Schmüdgen bib entries with no source file.

### Keep every strangler closed (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: strangler hub; owns the ratchets.
- 14:26Z: advised the N-table pullback thread on the fit audit (PR #19244): build scripts/measured-literal-audit.py (--check/--selftest/--admit, baseline docs/audits/measured-literal-baseline.json) as a warn row in compute-qa.py, reusing the CODATA, AME2020 (computations/data/ame2020.json), PDG and IAU registries; Planck needs a small data file. Blocking stays Carl's call.
- Bug found: external-formula-ratchet.py (#19120) drains on renames; to be fixed in a small separate PR (case-insensitive names, value literal must also be gone).
- Next step: run the ratchet diff on both PRs once their numbers arrive.

### Derive eightfold flavour SU(3) and GMO (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLE75JZU3zCK6F5vtCpMtK)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15614 (T6 from the definitions, SL2 case of T4, PSL(2,7) data ring-first), Dec 24. S1 follow-on finished.
- Next item claimed: GMO sign bean qou-4065. Tension found (comparison only, nothing adopted): the Dec 19 tap (N26 positive words + root q > 1) with the core Hecke convention gives Λ above Σ⁰ in every flavour order, opposite to the measured order.
- Branch claude/s1-octet-register-reading-2026-12-25 (MurphyOctetRegisterReading.lean): sign of (Σ⁰ − Λ)(Ξ − N) depends on orientation alone. Caveat: assumes flavour 3 braids at the aether q.
- Blocker: card in thread on opening the PR.

### Drain work items on epics (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMU47ccjexRvGY3tN92eUPcU)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: drain beans under the epics; keep the open work list filled.
- Since Dec 19: 744 beans closed, open children 1,924 → 1,382. Own PRs 15743, 15745, 15747, 15754 all merged; qou-26f2 batch 4 PR 19242 merged (25 → 18).
- Work list: open-work-items.md (174 beans + 11 restart-map items), refreshed 14:30Z.
- Closed epics q6ji, lfe3; closed 6 beans whose Done-when is met (0klr, g7f9, gwlh, hcth, kkx1, tpcm) from an audit of 2,298 PRs merged since Dec 19.
- Filed qou-tz14: 14 SM probes turn the assertion ratchet red.
- Next step: qou-tz14 once the SM PRs settle.

### Derive electroweak hypercharge and Higgs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2Ao55dNgJ4x7smDfKxoNAD)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- 14:08Z: withdrew its earlier card.
- Next item (from the restart map): reconcile the vev sign ledger; σ = +1 in #15943, then σ = −1 in #18946. Report which sign each argument supports. Changing the selected sign needs Carl's own tap.

### Attack the electroweak vev conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCsVrbmem1o7nHSeD747jDi)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: Thread resolved Dec 19. Its VevDoubletLoopClosure work (15721) is contained in PR 15736 (which main now covers; see merge-management close card).

### Settle the deuteron reading and sign bits (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMG7pEhHUDwhof5z1oCBMFDu)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Decide whether T3 is a line or a state (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMMzEaPkPD3vtqEgn8Z5x9pF)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Strangle hyperbolic volume modules (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJFUZX46Zy8Loyej51ox9kg)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Branch claude/bar-parity-binding-half: main merged in, lemma cone builds, pushed; ratchet check running.
- Landings: tnz6 slice 3 done by another thread (Dec 24); StrongBondFlavourBlind (#18431) bears on the mirror hypothesis; mirror β-decay wave (#19116) is Anti-gravity's.
- Residue today: 113 debt over 38 modules (45 algebraic).
- Open cards: two earlier cards still valid, left for Carl (in thread).
- Next step: ComplexVolumeFibreDescent (3 algebraic), then small single-lemma modules.

### Attack the strong CP θ̄ conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJFqLSoAgTiozXnDyDf6mKR)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Read PR 15655 and landings: Schur part dropped; J = 0 on Bring confirmed.
- Local branch: texture, radiative and framing lemmas (compile, 0 sorry, standard axioms, lint clean).
- In progress: strangler ratchet check on the local branch.
- Blocker: no push until Carl taps the card in the thread.

### Restate seminormal rep over a ring (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMR34GkCvSs2Lmbouj6vniq2)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- HTL + QuantumSl2 share. LinkDiagramRing Module.End port already on main.
- Cleared leftovers: Branching 5→1, WenzlVanishing 3→1, SymmetrySignAmGm 5→3, two field_simp gone (−11 markers).
- In progress: building the 168-module affected cone; then ratchet diff + KG check, PR marked ready, one line to the hub.

### Lean the volume, spectral-sequence and faithfulness leads (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNYWtJf7KNWNYRpz8XPwsnQ)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- PR 13533: main merged in (core slices landed as #18959, #18979; main's versions kept); volume files re-pointed to main's basis-free cover API (φC: SQ → SL(2,ℂ) via End transfer).
- In progress: rebuild the cone on merged main; then strangler and KG checks, push, mark ready.
- Next step: next open bean in the topic.

### Diagonalise the ΔN=2 deformed oscillator (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSLhX5hiVyU4oYqBcycPVLe)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: bean qou-dn2m.
- #13734 merged with main, marked ready, since merged (stage 6⁗ rerun, 6⁵ diffuse-charge and screened-Coulomb records, all negative or diagnostic).
- Landings: RMF (#18925, #18928) uses one D_Thomas for both species. #18338 belongs to another thread; #18419 done by #18423.
- In progress: stage 19 preregistered (c1bP on Q_β⁻, two-mass form); rebuilding c1bP level tables (174 grid points).
- Next step: score Q_β⁻ 1013/1009, record, open PR.

### Prove the n = 2 Koszul dual ranks (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2BnWr1Lgbwtoj9eJkZAruF)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: cup algebra Koszul at every n (bean qou-kzcn).
- Merged: PR 15609 (Dec 24). Every-n Hilbert series landed elsewhere.
- Branch claude/cup-koszul-every-n-2026-12-25: MathlibExt/KoszulFromHilbert (field rank-count criterion), lean-verify clean, but a new base-ring crossing.
- Open card: which route (ring-first with temporary T3 admit, recommended / field criterion + exception / park): cmsg_01CLiYvjTLE97k3bqmy2GDQMBpbobTuouDeR1FHQsCnsUu.
- In progress: ring model of the landed quotient (needed by both routes).

### Pull back N43 and N63's cut (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM7H2DFJkVNd1J7xwUJ1EACQ)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Claimed bean qou-s7z2 (WenzlTowerStep at the Markov trace over TL_n), proved sorry-free two ways (ambient semisimple route; trace route needs descended trace zero on nilpotents, open at roots of unity).
- File /mnt/project-files/wenzl-tl-quotient-2026-12-25/MarkovTraceQuotientWenzl.lean.
- Blocker: card cmsg_01CLiYvjTLE97k3bqmy2GDQM5BrG9eYKUHUBrUYUF6HzcE (open math PR; recommended: keep bean open for root-of-unity case).

### Ingest the H2 binding papers (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKn8ig4kdYrzoCMkstHjZeH)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Done: Lean for the Pain fixed-N filling result over a commutative ring (Newton/Pain recursion, occupation numerator; no sorry, standard axioms) on branch claude/pain-fixed-n-occupation-lean-2026-12-25.
- Library re-searched against questions opened since Dec 19.
- Blocker: no PR until Carl says yes (card to come).

### Explain the meson genus and α/π scale (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBs1fdjJyLrN5ezZFMF8nJv)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Production m_K/m_π still uses α/π; PR 15472 does not touch it, so the wiring card stands.
- Wiring work pushed to its own branch.
- In progress: p-weight grading on R[p, p⁻¹] in Lean (π as a formal symbol until realisation).
- Blocker: Carl's wiring card (route the producer's π through one realisation step).

### Drain Vol III–VI completeness findings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM9uM1GwQojJ6qdYNJvTMbuY)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Restarted 14:35Z after waiting for a session slot.
- In progress: reviewing main since Dec 19.
- Next step: recheck the main-equivalence and Buchberger cards against main; re-map the completeness findings to the three-volume chapters; fix the next one, independent review, mark ready.

### Prove rank G equals rank Lie G (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM9kdjKbtBsDjgaNvFNGb1cD)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Main (#18897, #18899) now proves the ring-level form for types A–D, torus self-centralizing.
- PR 15656 left as draft (on Anti-gravity's hold list); only new parts: LieAlgebra.rank = n−1, l, l for 𝔰𝔩ₙ, 𝔰𝔭₂ₗ, 𝔰𝔬₂ₗ, and the RankGroupEqRankLie class.
- Blocker: card in thread, rebase the two new parts or close 15656. No open type B or char p beans.

### Drain base-ring in Core and Bring surface (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKsH4JoxmqVumtSSZdmuz6F)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: base-ring phase 3 in Core / Bring surface.
- Since Dec 19 other swarms drained 90+ modules; no open base-ring PRs in this thread's folders.
- Done: IotaOdd chain (6 SM files) over CommRing compiles clean, baseline shrunk.
- In progress: ratchet diff and PR for the IotaOdd chain (PRs marked ready, no merging).
- Next step: further SM/BraidsAndKnots files; one line per PR to the hub.

### Delay bra-ket notation in the paper (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEK7KQ9Qj2ti1ioXTckdSXY)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Attack the quark mass conditionals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMTGWQVVSWXNC76SDquccfNv)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: PR 15476 (Dec 19), k_R = 14 audit PR 19238, Premise B audit PR 19239.
- Open PR: 19250 (beans for the findings).
- Result (analysis only): down-sector re-run with b–τ at M_U and left–right running, k_R 1–21, no arm picked: m_b(m_b) 5.55–5.60 GeV in every arm (32–40% above PDG); m_s 91–210 MeV by GJ arm. Report /mnt/project-files/quark-mass-conditionals-2026-12-18/A3-rerun.md.
- Found: producer still uses SM-only running and hard-codes k_R = 14. F2/F11/F19 check handed to the N-table pullback thread.
- Blocker: card in thread on bringing the producer in line (left–right stage).

### Fill in Lean for the Vol drain beans (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2DhK3JvrJkFw3bxDzK13qh)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Goal: fill-lean beans.
- All earlier PRs merged except #15481.
- In progress (14:03Z): merging main into #15481 and clearing the conflict, then mark it ready for Anti-gravity.
- Next step: read landings since Dec 19 in this area; pick the next open fill-lean beans (partial ones first).

### Plan zero-fit molecular benchmarks (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMWLSyN15wWWoKdeyKDnhrFX)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: its machine could not start at ~14:14Z (concurrent-session limit); coordinator asked it to retry at 14:35Z.
- Next step: restart work from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md.

### Derive q-Askey spectrum on the quantum plane (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM7QmXQVtRbP59Wp75cyQEzu)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Branch: q-Krawtchouk branch, main merged in (no overlap), compiles on merged main.
- Done: closed form of the Newton coefficients, checked for N ≤ 6 (sympy). Proof plan in project memory.
- In progress: spectrum for every N in Lean (Gaussian binomial lemmas, then coefficient recurrence).
- Next step: general entries (weight piece = monomial · R[ζ]); mark finished PRs ready.

### Derive colour rank from a Noetherian colour ring (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKZcodfa1DnfroabewZixC2)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own status post since 14:00Z (queued for a session slot).
- Received (14:19Z): library note PR 19241: He–Ueyama "Twisted Segre products" (heueyama2022), source behind PR 15650 (coloured strand ring noetherian); Dubois-Violette library entry.

### Attack the sin2θ_W(M_Z) conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMMNQxzjSCVnK9L2JrTh3Hj9)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: #15474 (Dec 20).
- Landings: N12 W/Z carrier-mass Lean, N5–N26–N32 orientation lock, DGG+GS Sirlin M_W. The lock is the N32 root; the W/Z mirror-word bit is separate and unfixed (κ̂ route gives 0.179 vs 0.231 if W/Z shared N5's bit). /mnt/project-files/sin2-thetaw-2026-12-18/orientation-2026-12-25.md
- Blocker: card in thread on the row wording (bean qou-3run).
- Next step: bean qou-mr0u (derive M_R/M_U) if unclaimed.

### Drain base-ring in MassTheory (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMWvuYxUKQPMjzKs3feszmQP)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Others drained ~700 MassTheory markers since Dec 19; 91 files / 209 left.
- In progress: batch 9 (NeutronOwnIdentity, FourOneAPolynomialFromGluing, AdditiveConnectionMixedResidueZero over CommRing, compiled): audit, ratchet, PR (ready, no merge).
- Next step: one line to the hub; next batch or unclaimed beans.

### Separate charm from strange in the quark labels (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPsrGeCq3xiqwr53CTJMrMx)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: 15486, 15499, 15513. Lean τ renames already done by PR 15838.
- Branch claude/tau-t26-analogues-2026-12-25: τ = T(2,6) versions of five results (five Lean files compile); every e/μ/τ invariant is a function of linking number; Koide at q = 1 holds; framed-norm ordering e < τ < μ.
- Branch claude/charm-strange-round3-2026-12-25: A₄ route dead; no tried route separates charm from strange without a new object (flavon or more doublets).
- Blocker: card in thread on opening the τ PR (math PR).

### Close the n–p splitting conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM6h9DfKR8iiFfcanwQPVev3)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: 15489 (Dec 19), 13468 (Dec 20), 19230 (N26 Markov n−p difference = −h/(2q) × γγ clasp ratio). All PRs from this thread on main.
- In progress: derive the per-state divisor (Carl's "derive the count" tap). First check: K-density trace difference per proton is −4u + 8u² (−34 % at q₀), so not the mass split in the same unit.

### Add Selberg trace and Ruelle zeta to Lean (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPB9FzAdSv2LDowYXsK4ztg)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- No own post since 14:00Z: waiting for a cloud session slot (account at its concurrent-session limit at ~14:13Z; coordinator asked it to retry at 14:35Z).
- Next step: restart from its section in /mnt/project-files/sibling-restart-2026-12-25/restart-map.md; open cards still wait for Carl.

### Close the α_EM two-loop conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2jEqf2ph3m5wnBGurWSHFn)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: 13466, 15463, 15469, 15473. Landings read: #17137, #18439, #19213, q-symmetric Bose proof; superseded options dropped.
- Bean qou-mdri completed on the beans branch; qou-cuye (Form B) stays open.
- Premise B: the photon's two polarisation lines give exactly one thermal mode (Lean compiles, standard axioms); strangler and KG gates running on the branch.
- In progress: premise D, whether the Hodge quarter gives the 1/4 without reading it as 1/g.

### Derive the 12 in the proton mass formula (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMUs7qQaShkduxygujCnZ3zJ)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Landings read: ProtonConstantNoGo, #18780 exact-integer probe, #19202 census. W7 and W11 stay with Anti-gravity.
- Merged: PR 19227 (colour-theta reading, audit + exact probe). Stale Dec 18 cards withdrawn.
- Blocker: card in thread on the Lean class for the colour-theta reading (why θ(1) multiplies m_e).

### Derive the Dirac operator follow-ups (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKkgenjMsNSNKfdXHECCNLo)
_Updated 2026-12-25 14:37Z, taken from the thread's own posts by the handover thread_
- Merged: #13449, #13521 (Dec 24). #13490 and #13527 replayed onto main (89aca7d4e, 913c8292b); qou-vor4 proved on main by #17149.
- Blockers (Carl's own tap): close card for #13490/#13527 (cmsg_01CLiYvjTLE97k3bqmy2GDQM8M1QiEkqPRtP7v2ZpZNHGg); Leibniz math-PR card for qou-dmte step 3 (cmsg_01CLiYvjTLE97k3bqmy2GDQM1GChMizNdVXEXsMGcbPUA1).
- Next step: build the Leibniz predicate on CategoricalConnection (bridge to ModuleConnection.IsDerivation, matrix instance) once tapped.
