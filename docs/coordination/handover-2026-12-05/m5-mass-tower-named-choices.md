---
thread: Derive the remaining mass-tower named choices (M5)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMS7F1sdWYPDsRc77oTEpWGx
state: blocked
updated: 2026-12-05T09:10Z
---
# Derive the remaining mass-tower named choices (M5)

## Goal and state
This thread derives or narrows the mass-tower named choices N13, N17, N18, N20, N24 and N25 (bean qou-nt06). It also checks the centre chart E_Z.

The centre chart E_Z (PR 11420) is merged. N13 and N25 were reworded (Carl's tap). The prime-piece rule is adopted, and the integer normaliser d_J is derived and kept (Carl's tap).

Two results are now proved negatives:
- The centre chart cannot be Markov-compatible. Any Markov-compatible chart is the Markov trace, where x = 1 (`markov_weights_eq_qdim`, PR 11693).
- The Brunnian coupler share is bounded, and it adds only about 2 keV to u₃. It lies in [0, 1] by Cauchy–Schwarz in the Markov GNS space.

N17: the logarithm in the slot functional is now forced. Every Ĝ_m → Ĝ_a morphism is a multiple of log (Lean, PR 11733). What N17 still assumes is that the slot sites are independent.

Open: N18 and N20. N20 positivity does not select exclusion.

## Open PRs and branches
- qou#11701 "Mass-tower: Markov-compatible charts are the Markov trace; bounded Brunnian coupler share (Lean)". Green, and queued 5th by the merge thread. It carries the owner-rulings row for d_J (tap verified).
  reset; cd ~/space_cats/qou && git fetch && git switch claude/m5-markov-chart-citation && git pull
- qou#11733 "M5 N17: the logarithm in the slot functional is forced (Lean)". Just opened; CI pending. Its strangler diff is clean.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/m5-n17-slot-log-unique && git pull
- A stray branch, claude/n23-centre-chart-merge, has no PR. It is harmless, but it can't be deleted through the proxy.

## Next derivation step
If Carl taps "Reword N17", edit the N17 row in intro-named-choices.md and item 2 of mtower-assumed-principles.md, and add an owner-rulings row with his tap id. All of this goes on PR 11733. The count stays 21, and the ratchet must pass.

Then continue with N18. The lead is whether piece-locality follows from extensivity under tensor-independent composition, using the same Ĝ_m argument as N17 on the split/# decomposition.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM4Ux1V3qk3hNwNa31quCQy5 "Reword N17 now that the logarithm in the slot functional is proved?" — OPEN. The recommended option is "Reword N17 (log derived)".
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMSWse5D2w455jiUayX4sewH "Keep the derived integer normaliser?" — TAPPED "Keep integer d_J (derived)" at 08:29:27Z Dec 5, as a platform-verified tap on the card. The ruling row is in PR 11701.
- Earlier taps (ids in memory note mass-tower-m5-named-choices): N13/N25 rewordings on card cmsg_01CLiYvjTLE97k3bqmy2GDQMJ5HKrCPwpkZkxQNtnAt9MK, and the prime-piece chart on card cmsg_01CLiYvjTLE97k3bqmy2GDQMH761WyzRSwihYQLVXuREn1.

## Beans
- qou-nt06 (M5 named choices) — in progress.
- qou-jkyz (Markov stabilisation) — now a proved no-go per PR 11701. Close it once 11701 merges.
- qou-2y6k — completed (beans PR 11632).

## Notes for the next session
- Memory: /channel_private/mass-tower-m5-named-choices.md (full history, tap ids, build recipe).
- Ledger: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md, in the M5 sections.
- Lean build:
  - Run `source scripts/lean-direct-env.sh`, with PATH=~/.elan/toolchains/leanprover--lean4---v4.24.0/bin.
  - Oleans for Mathlib PowerSeries/MvPowerSeries Substitution that are missing from the cache: clone mathlib4 at f897ebcf into ~/mathlib4, then run `CLONE=~/mathlib4 scripts/build-missing-mathlib-oleans.sh <mods>`.
  - Build the QOU cone with `scripts/lean-direct-cone.sh <Module>`.
- Run `scripts/strangler-ratchet-diff.py --base origin/main` before every push. New Lean goes over CommRing or an ordered comm ring.
- The Brunnian share probe (computations/probes/mtower/m5_coupler_cs_share_probe.py) needs M1's block probe from PR 11613 beside it.
