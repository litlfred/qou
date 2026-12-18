---
thread: Drain the base-ring regression
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM6nyssGuV7vFAZi1nHWvXfg
state: working
updated: 2026-12-11T14:15Z
---
# Drain the base-ring regression (S-BR hub)

## Goal and state
Goal: get `python3 scripts/base-ring-audit.py --check` to pass (the qou-lean-rules §7c field → commutative-ring strangler).

- **Main 08df7223c55 (Dec 11):** baseline 1238, 299 field-bound exceptions, 92 grown entries in 69 files, 10 stale entries.
- **Dec 4:** 473 grown entries.
- All hub PRs are merged: #11436, #11438, #11451 and #11534. #11601 (the Kauffman/positive-loop TL chain) went in through merge train #11812.
- I have no record of siblings BR-1..BR-5 or shards S-BR6..S-BR9 (briefs in /mnt/project-files/strangler-guard-2026-12-04/base-ring/brief-S-BR*.md) after Dec 5. Check which of those threads are still alive.

## Open PRs and branches
- **No open hub PRs.** Every local strangle-base-ring branch is merged into main, and each one except htl-exc is also on origin.
- **To view the current state:**
  `reset; cd ~/space_cats/qou && git fetch && git switch main && git pull && python3 scripts/base-ring-audit.py --check`

## Next step
1. Run `--shrink`. This removes only the 10 stale entries; never use `--write`.
2. Re-shard the 69 remaining files by directory.
3. Restate each file with unit hypotheses (`IsUnit`, `Ring.inverse`), or file it as an exception with its reason.
- Certificate tools: /mnt/project-files/strangler-guard-2026-12-04/base-ring/tools/ (autolc.py). Copy them to /tmp/claude-0/lctools/ before use.
- Run `scripts/strangler-ratchet-diff.py` before every PR.

- BR-3 (Dec 11): q_ns files clean on main; last FluidDynamics file HeckeMultispeciesLift in PR 13452 (waits; merge runner stopped per Carl). BR-3 done once it merges.

## Waiting on Carl
None. His taps already applied:
- qIntBalZ/ocneanuWeight with unit hypotheses (Dec 4, 17:33Z).
- schurPrincipal with unit hypotheses (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMAHJzBpt58Z2kcVTeePUEs1).

## Beans
- **qou-tsd2:** TarskiSign dyadic 2^k-scaled restatement (follow-up).
- **qou-gg5r:** GammaGammaEndpointSelection (done, 17/3 remainder filed as an exception).
- **qou-zspc:** HeckeDiracCovarianceObstructions remainder.
- **hkmt:** the TL semisimplification exceptions.

## Notes
- **Field-bound root-of-unity TL tail:** primitive-root [m] ≠ 0 only gives a unit over a field. TLSpinChainMarkovTrace can be restated with q a unit.
- **Proof tip (BR-5):** `generalize Ring.inverse q = r at *` then `grind`.
- **Build gotcha:** never include the umbrella module `QOU` in a cone build.
