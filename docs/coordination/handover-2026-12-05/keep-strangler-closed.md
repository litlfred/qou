---
thread: Keep every strangler closed
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj
state: working
updated: 2026-12-05T09:10Z
---
# Keep every strangler closed

## Goal and state
Keep every finished strangler finished: each strict ratchet in `scripts/lean-qa.py --fast` is drain-only, and nothing new may cross. The guard is in place:
- `scripts/strangler-ratchet-diff.py` reports only crossings that a change adds.
- The skill is `skills/local/strangler-guard.md`.
- The commit hook warns; the merge queue blocks on exit 1 (#11320, #11531, ruling #11518).

The merge thread now holds any PR that clears a ratchet only through a `Strangler-admit:` line, unless the admit is a designed one (Dec 5, 08:53Z).

Lean reds on main were fixed by #11695 and #11706 (both merged).

Ratchet state (approximate; re-measure with `python3 scripts/lean-qa.py --fast`, which takes more than 2 minutes):
- transcendental-boundary: 0.
- transcendental-per-theorem: red on main, 8129 against a baseline of 8120. The +9 is KZ debt that #11624 and #11675 admitted. It is handed back to the KZ thread to drain. Do not write it into the baseline.
- base-ring: about 325 files; S-BR siblings are draining it.
- mathlibext-namespace: 84 on main, 74 queued (#11650).
- coev-routing: about 86 after #11611 and #11612.
- divided-power: a 21-file backlog in `scripts/divided-power-survey-baseline.json`. The coordinator was asked for a drain sibling; confirm it started.

## Open PRs and branches
- No open PR from this thread. All its PRs are merged: #11320, #11321 (boundary thread), #11518, #11531, #11695, #11706.
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Next derivation step
1. Confirm that the "Build KZ monodromy tower instance" thread (cmsg_01CLiYvjTLE97k3bqmy2GDQM8Vd8Wy4vZEtgA29Ju9UkrZ) drains the 9 KZ per-theorem debt items:
   - Move heckeMonodromy_family to Core.
   - Leave one archimedean step per module in Instance, Level and ForcesConventionD.
2. Re-run `lean-qa.py --fast` on main after each merge train. When a row is red, find the crossing PR with `strangler-ratchet-diff.py --base <parent>`, then fix forward or send it back to that PR's thread.

## Waiting on Carl (cards and taps)
- Nothing open.
- Done: "Block on merge queue only", tapped on project-chat card cmsg_01CLiYvjTLE97k3bqmy2GDQMQwX9cyErn8vKkrdZ9VGctu.
- Done: "Yes, record and push it", tapped on card cmsg_01CLiYvjTLE97k3bqmy2GDQM4JpYSmRLf8gX8ebceefzrC.
- Both taps are recorded in docs/coordination/owner-rulings.md by #11518.

## Beans
- qou-dk7p: transcendental boundary, at 0, guard only.
- Base-ring drain beans are owned by the S-BR siblings (see memory note base-ring-drain-siblings).

## Notes for the next session
- Briefs: /mnt/project-files/strangler-guard-2026-12-04/ (briefs.md, base-ring/).
- Drain sibling threads:
  - "Drain the base-ring regression" (S-BR, BR-1..9).
  - "Fix the MathlibExt namespace regression".
  - "Move analytic results onto the Coev axiom".
  - "Strangle each transcendental Lean proof".
- Gotchas:
  - Exit 3 from the diff tool means UNKNOWN, never a pass.
  - A Lean red on main can be stale oleans, so rebuild the cone (`scripts/lean-direct-cone.sh -k`) before diagnosing.
  - Base-ring restatements (hbarQ → stepBwd, tauE → Ring.inverse) broke downstream `unfold`s. Fix those with the `_eq_div` lemmas.
- Never grow a baseline, and never weaken a statement or add sorry, axiom, True or native_decide.
