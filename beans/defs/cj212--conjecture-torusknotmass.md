---
# cj212
$schema: bean/1.0.0
title: 'Conjecture carrier: TorusKnotMass (TorusKnotMass.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T16:01:16Z
parent: qou-v2om
---

§3b conjecture-class Lean carrier `instance : TorusKnotMass := sorry` at folio/quantum-observable-universe/lean/QOU/BraidKnot/TorusKnotMass.lean:123. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Round 76 Progress (2026-11-17T12:02:46Z)
- Advanced in PR `litlfred/qou#8337` (branch `feat/round76-torusmass-pinchoct-gramsig-motivic-spectrahedral-43c1`, head `df1ab810bdd422f72dc74878dc341f5f55564271`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — checked against main's Lean (milestone drain qou-sfms, batch A, theme card 'lean' option A)
The sorry carrier this bean names is gone: QOU/BraidsAndKnots/TorusKnotMass.lean now takes [TorusKnotMass] as a class hypothesis (0 sorry). The conjecture itself is still open, so this stays as its tracking bean. Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 05:22Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier.



## 2026-12-27 06:29Z audit result
TorusKnotMass is always inhabited and has no content. Its growth heuristic fails for torus knots, and its ratio 6/5 disagrees with the paper's Higgs formula. Recommendation: retire it to fsh-guts. An owner card for the PR is pending.



## 2026-12-27 11:03Z
The owner approved it; it is litlfred/qou#20531 (helium-4 and torus-knot classes), with the merge manager.



## 2026-12-27 16:02Z: litlfred/qou#20531 merged (e416c9de77)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
