---
thread: Strangle Kashaev asymptotics modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMEtYmXwc6HDFDmqhw46U1Sw
state: review_ready
updated: 2026-12-05T09:10Z
---
# Strangle Kashaev asymptotics modules (bean qou-tnz7)

## Goal and state
Per-theorem transcendental strangler for the Kashaev asymptotics family: one archimedean step per file (`Archimedean step: T2 <decl>` markers on 32 modules), and the algebra moves to QOU/Core/KashaevLevelProduct.lean over an ordered comm ring. Core now holds:
- level products, the down–up–down argmax and the sandwich g_{k*} ≤ ⟨4₁⟩_N ≤ N g_{k*};
- Cassini log-concavity;
- the rotation orbit, cot drift and q-Gaussian tail (rot_tail_le);
- the below-window bound (sum_levelProd_below_le) and the distance reindex (sum_Icc_eq_sum_range_reflect).

New one-step files are KashaevFactorSigns (T2) and KashaevRotationReading (T2). Debt went down as follows: KashaevArgmax 12→2, KashaevTailBound 24→21, and others (see the baseline JSON). Gates are clean and the cones build.

## Open PRs and branches
- qou#11559 Kashaev strangler (tnz7). It is open, CI is green and it waits for the merge queue (after the 11513 stack, --no-ff). Head is d8b08f10f08.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/kashaev-strangler-tnz7-2026-12-04 && git pull

## Next derivation step
Re-prove the KashaevTailBound tails (kashaevProd_right_tail / _left_tail) from Core rot_tail_le, leaving 1 − u ≤ e^{−u} as the step. This does not lower the debt count by itself. The remaining 21 TailBound items are genuine exp/√ estimates, which need restating on cuts:
- reuse tnz2's cosCut/rootCut (PRs 11578, 11591) and don't duplicate them;
- keep the names and statements of sum_kashaevProd_right_beyond_le, sum_kashaevProd_left_beyond_le and sum_kashaevProd_below_window_le_argmax, because PR 11408 uses them.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM17AVKVkYV4EGrj81MLZjNN, "Retire Kashaev Lean lemmas that Core now proves, keeping a Recycle Bin copy?". Tapped "Yes, retire with bin copy (Rec.)" at 23:26Z Dec 4; the row is in owner-rulings. Nothing else is open.

## Beans
- qou-tnz7 Kashaev asymptotics strangler — in progress (PR 11559)

## Notes for the next session
- The bin copies are on fsh-guts at retired-lean/kashaev-strangler-2026-12-04. Use scripts/retire-to-fsh-guts.sh --no-remove, then delete in the branch.
- Lower baselines with a regex edit, never json.dump.
- Field binders in Core trip the base-ring gate; use ⅟2 or Ring.inverse with IsUnit.
- Cone builder: see memory note kashaev-strangler-tnz7.
