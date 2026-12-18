---
thread: Review the drain and Wigner drafts
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM88oiRe9gyzZqDhFW5CTGXH
state: review_ready
updated: 2026-12-11T16:10Z
---
# Review the drain and Wigner drafts

## Goal and state
Independent review of the result-completeness drain stack and the Wigner/nuclear drafts (bean qou-h0v1 §3). Every Lean file was compiled lean-direct (0 sorry, standard axioms), every narrative was checked against its Lean, KG JSON-LD check passes, and strangler-ratchet-diff is clean on every final head. Main is merged into all PRs whose base is main. Nothing merged; all PRs are still drafts and wait for Carl's tap and the merge steward.

Found and fixed during review:
- #13403: `figureEightOp_eigenvalue_outside` did not compile (linarith failed); proof step rewritten, statement unchanged.
- #13412/#13414: three blocks had `renamedFrom` equal to their own new label (chirality, reeb-u1-chart-swap, categorical-lichnerowicz); now point at the old prop: labels.
- #13417: variational-equations proof said keeping the factor 2 made it characteristic-free; reworded (first variation = coefficient of 2t).
- #13419: stale "Part (1)" label in trace-locality proof.
- #13413: `contact_energy` took the even-pair sum of s − t as a hypothesis that the statement presented as derived; now stated as an assumption (standing rule 2, hidden hypothesis → state it).

## Open PRs and branches (qou, all drafts, review done)
- #13403 batch 1 — 6 verdicts pass, baseline 194→189, head 396a5f34edc1
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-1-2026-12-10 && git pull
- #13408 batch 2 — statement changes only, no Lean; head unchanged
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-2-2026-12-11 && git pull
- #13412 batch 3 — renamedFrom fix, head 57175bcb63a0
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-3-2026-12-11 && git pull
- #13414 batch 4 — renamedFrom fix, head e2ca6c55b744
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-4-2026-12-11 && git pull
- #13417 batch 5 — 2 verdicts pass, head aeb5b10d16b5
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-5-2026-12-11 && git pull
- #13419 batch 6 — 5 verdicts pass, baseline 189→180, head f3b1a67796a4
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rc-drain-6-2026-12-11 && git pull
- #13407 spin–isospin channel split — re-review pass, head 85c78bf6ab61
  reset; cd ~/space_cats/qou && git fetch && git switch claude/wigner-spin-isospin-channel-split-2026-12-11 && git pull
- #13413 κ_W derivation — #13407 merged in, review pass, head f449604b2785
  reset; cd ~/space_cats/qou && git fetch && git switch claude/wigner-kappa-w-derivation-2026-12-11 && git pull
- #13409 pairing gap Δ = GΩ/2 — 2 verdicts pass, head 8bfc5203f5ab
  reset; cd ~/space_cats/qou && git fetch && git switch claude/derived-pairing-gap-2026-12-11 && git pull
- #13406 Wigner cusp shape test — head a53f2f04f8a5. Strangler had 1 new crossing (mp.dps in the probe); fixed by exact rational arithmetic, same preregistered rule and verdict (L = ½ ln G agrees with the first run to every digit), amendment noted in RESULTS.md, witness re-stamped at c20ea11a24e. Strangler clean vs 08df7223c5, KG PASS
  reset; cd ~/space_cats/qou && git fetch && git switch claude/wigner-cusp-shape-test-2026-12-11 && git pull
- #13415 "Reading (virial)" label — head 17f482115c33 (main merged; stale agreement re-reviewed, strangler clean vs 08df7223c5, KG PASS)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/symmetry-kink-reading-virial-label-2026-12-11 && git pull

## Next step
Landing order for the steward: #13403 any time; #13408 → #13412 → #13414 → #13417 → #13419 in order (retarget each to main after its parent lands); #13407 before #13413. Conflicts to expect, all generated or append-only: `docs/audits/result-completeness-baseline.json` between #13403 and the stack (regenerate with `result-completeness-ratchet.py --update` on a full checkout), `owner-rulings.md` (union), and `PREREGISTRATION_lipkin_nogami_shared_core_qbeta_qalpha.md` between #13409 and #13415 (union; the second to land re-stamps the lipkin-nogami witness and runs `generate-accuracy-scorecard.py --write`).

## Waiting on Carl (cards and taps)
- Merge taps for these drafts: none asked from this thread. The coordinator asks.

## Beans
- qou-h0v1 handover — this thread covered §3 "Drain stack" and "Wigner and nuclear".
- All tracking beans the stack cites exist (qou-2uhe, qou-s8r4, qou-tdp8, qou-hj1p, qou-ak2j, qou-2n36, qou-qwls, qou-tmdb, qou-veym, qou-vaxh, qou-n7c8, qou-eocf, qou-lxvm, qou-n2un, qou-kmab).

## Notes for the next session
- ACCURACY `--check` fails on main itself (accuracy-headlines witness stale); #13415 adds two self-stale witnesses (comment-only producer edits). Warn-only, not a merge gate.
- `notation/definition-index.md` still lists the old prop: labels; it is written by the platform's generate-index, not `gen-volume-indices.ts`.
- Lean compiled against the Dec 7 olean cache; `lean-direct-cone.sh` reported the imported library cones up to date.
- Reviewer id used: `agent:independent-review-3-2026-12-11`.
