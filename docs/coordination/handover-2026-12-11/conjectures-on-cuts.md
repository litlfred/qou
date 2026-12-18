---
thread: Restate conjectures on cuts
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMQcYw32T4XMR4Y8AaqAFfim
state: review_ready
updated: 2026-12-11T14:15Z
---
# Restate conjectures on cuts

## Goal and state
The transcendence conjectures are restated on located cuts, and the cut forms are the primary statements (Carl's tap "Adopt all families as drafted", card cmsg_01CLiYvjTLE97k3bqmy2GDQMJikbybpHFLLvqVS8iPGZWA, 21:01Z Dec 4).

All PRs are merged: 11532, 11533, 11568, 11571, 11578, 11585 and 11591. They cover:
- the Periods batch, π transcendence and cut arithmetic;
- algebraic root cuts;
- the Rohrlich–Lang hypothesis on cuts;
- the 4₁ volume conjecture as a cut theorem, which transports the real proof;
- the Mertens ε-form (RH stays open).

## Open PRs and branches
- None open. Every branch is pushed. The one exception is local commit 62b1ddba5 on claude/transcendental-per-theorem-strangler, a superseded copy of the tiny-Transcendental layout. Its content (Realisation/CutRealisation and the Bridges gate) is on main through #11513, so it was not force-pushed.

## Next derivation step
- Final Rohrlich–Lang assembly: RohrlichLangConjecture ⇔ its cut form via GammaMonomialAlgebraicCut. Translation moves the arguments into (0,1]. This is unblocked because #11515 merged.
  Start from main: reset; cd ~/space_cats/qou && git fetch && git switch main && git pull
- After that: Schanuel E1 on cuts (needs complex exp #11584), then a Vol(5₂) Bloch–Wigner cut.

## Waiting on Carl (cards and taps)
- Nothing open.

## Beans
- qou-tnz2 Conjectures on cuts (milestone qou-tnz0): in progress (RL assembly, Schanuel and 5₂ remain)

## Notes for the next session
- Memory: /channel_private/conjectures-on-cuts.md. Audit note: docs/audits/2026-12-04-conjectures-on-cuts.md.
- Core files must have no field_simp and no Field, or the base-ring strangler blocks the merge. Run scripts/strangler-ratchet-diff.py before pushing.
