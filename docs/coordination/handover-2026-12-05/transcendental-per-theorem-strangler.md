---
thread: Strangle transcendental proofs per theorem
thread_id: (this thread; hub for the tiny-Transcendental swarm tnz1..tnzb and debt shards S1–S6)
state: review_ready
updated: 2026-12-05T09:10Z
---
# Strangle transcendental proofs per theorem

## Goal and state
Each QOU/Transcendental module reduces to ONE archimedean step (marker `Archimedean step: T1|T2|T3 <decl>`), and the algebra moves to Core over a comm ring or onto cuts. Gate: scripts/transcendental-per-theorem-audit.py (lean-qa row `transcendental-per-theorem`). A new crossing blocks the merge queue (Carl's tap, PR 11518). Layout is merged (PR 11513): Realisation/CutRealisation, Bridges/{Periods,Exponential,Gamma,Liouville}. Cut ops on main are CutApply, CutArithmetic (add, mulPos), OddModulus log/arctan monotone cuts and TrigStep. Debt baseline is ~8120. Main shows 8129 because 9 KZ points were admitted as new debt. Per the strangler hub, these are NOT written to the baseline: the KZ thread is draining them, so read those 4 GREW lines in a local --check as known.

## Open PRs and branches
- litlfred/qou#11721 cutOf x (real → located cut) + realise lemmas — queued in merge thread
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cut-of-real && git pull
- litlfred/qou#11736 Core/CutArithmeticSigned: Cut.neg, Cut.smul (k ≥ 0), Cut.invPos + realisation — queued ahead of 11538
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cut-arith-signed && git pull
- litlfred/qou#11520 beans for tiny-Transcendental milestone qou-tnz0 (tnz1..tnzb) — open
  reset; cd ~/space_cats/qou && git fetch && git switch claude/beans-tiny-transcendental && git pull

## Next derivation step
Once 11736 lands, S1 (nuclear shard) restates c·L, (i+j)·log q and e0(q)=1/(q(q−1)) on cuts using mulPos/neg/smul/invPos. Next infra if a shard asks: a general Cut.mul for signed cuts, built from neg + mulPos case split.

## Waiting on Carl (cards and taps)
- None open from this thread. Earlier taps used: tiny-Transcendental layout "Build it with a swarm" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM5GoBhb9R72XEsXXm1abppW); merge-queue block (cmsg_01CLiYvjTLE97k3bqmy2GDQM4JpYSmRLf8gX8ebceefzrC).
- T3 card cmsg_01CLiYvjTLE97k3bqmy2GDQMT438ehDjo1LVNWccddwwPC — status not confirmed here; check before relying on T3.

## Beans
- qou-tnz0 milestone, children tnz1..tnzb (PR 11520). Sibling threads own them (tnz1 bridges, tnz3 Hecke, tnz4 Čech/PL, tnz5 KZ, tnz6 hyperbolic volume, tnz7 Kashaev, tnz8 polylog, tnz9 Faddeev/qCLT, tnza physics, tnzb convenience reproofs); see their memory notes.
- Debt shards: S1 nuclear (chain to 11667, 8822→8695), S2 mass-cuts (11697, 11704 open); S3–S6 waiting for session slots (briefs below).

## Notes for the next session
- Briefs: /mnt/project-files/transcendental-strangler-2026-12-04/swarm-briefs.md (recipe 1–10), shards-2026-12-04-2305/ (S1–S6).
- Memory: /channel_private/transcendental-per-theorem-strangler.md.
- Lean in cloud: lean-cache-restore recipe (memory lean-cache-restore). Stale BraidKnotOctonion olean gives "Unknown constant Polynomial.aeval": rebuild it.
- Avoid field_simp in Core (trips base-ring ratchet); use div_sub_div + ring. Never grow a baseline except a designed `Strangler-admit:`.
