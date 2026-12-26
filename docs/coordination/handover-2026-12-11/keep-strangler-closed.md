---
thread: Keep every strangler closed
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj
state: working
updated: 2026-12-11T14:25Z
---
# Keep every strangler closed

## Goal and state
This thread keeps each finished strangler finished. Every strict ratchet in `scripts/lean-qa.py --fast` only drains, and nothing new may cross. The guard is `scripts/strangler-ratchet-diff.py` with skill `skills/local/strangler-guard.md`. The merge queue blocks on exit 1; the commit hook and PR checks only warn (Carl's tap, #11518). Since Dec 5 the merge thread also holds any PR whose only way past a ratchet is a `Strangler-admit:` line, unless that admit is a designed one.

Measured on main 08df7223c (2026-12-11 14:20Z):
- **Green:** transcendental-boundary, divided-power (the 21-file backlog is drained), mathlibext-namespace (green, so its namespace sibling is done), named-choices, nonexact-compute, local-classical and saddle-exactness.
- **Red, transcendental-per-theorem:** debt is 5612 against a baseline of 6814, so the net drain is large. But 65 modules grew, and 216 drained without the baseline being lowered.
- **Red, coev-routing:** 80 against a baseline of 75, with 5 new.
  - BraidKnotOctonion/TwistFillingNZ fillRoot (classical-choice).
  - FigureEightVolumeCDT dirichletLChiMinus3Two and sixTail (limit-existence).
  - MathlibExt/Polylog/Clausen clausenTwo (limit-existence).
  - MathlibExt/Polylog/ClausenHorn zetaR (limit-existence).
- **Red, base-ring:** the algebraic side has 1593 files against a baseline of 1238; 92 grew and 10 are stale.

The KZ per-theorem drain #11754 merged on Dec 5. Coev PRs #11611 and #11612 merged on Dec 5.

## Open PRs and branches
- No open PR from this thread. Every branch it holds is pushed, and all of its PRs are merged: #11320, #11518, #11531, #11695, #11706.
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Next derivation step
Find which merges crossed between Dec 5 and Dec 11. For each recent merge commit, run `python3 scripts/strangler-ratchet-diff.py --base <merge>^1` with that merge checked out. Send each crossing back to the thread that made it. Order:
1. The 5 coev items.
2. The 92 base-ring growth.
3. The 65 per-theorem growth.

The merge-queue gate should have stopped these. So also check whether the merge runners still call strangler-ratchet-diff, and whether they accepted admits for new debt.

Then lower the baselines for what drained:
- `transcendental-per-theorem-audit.py --write` only after the growth is fixed, so that growth is never absorbed.
- `base-ring-audit.py --shrink` for the 10 stale entries.

## Waiting on Carl (cards and taps)
- No card is open.
- Recorded in docs/coordination/owner-rulings.md (#11518):
  - "Block on merge queue only", tapped on card cmsg_01CLiYvjTLE97k3bqmy2GDQMQwX9cyErn8vKkrdZ9VGctu.
  - "Yes, record and push it", tapped on card cmsg_01CLiYvjTLE97k3bqmy2GDQM4JpYSmRLf8gX8ebceefzrC.

## Beans
- qou-dk7p: transcendental boundary, at 0, guard only.
- Base-ring drain beans belong to the S-BR siblings (memory note base-ring-drain-siblings).

## Notes for the next session
- Previous handover: /mnt/project-files/handover-2026-12-05/keep-strangler-closed.md.
- Briefs: /mnt/project-files/strangler-guard-2026-12-04/.
- Coev handover: /mnt/project-files/handover-2026-12-05/analytic-onto-coev.md.
- Running `lean-qa.py --fast` takes about 4.5 minutes.
- Exit 3 from the diff tool means UNKNOWN; never treat it as a pass.
- Before diagnosing a Lean red on main, rebuild the cone (`scripts/lean-direct-cone.sh -k`), since it may only be stale oleans.
- Never grow a baseline. Never weaken a statement or add sorry, axiom, True or native_decide.
