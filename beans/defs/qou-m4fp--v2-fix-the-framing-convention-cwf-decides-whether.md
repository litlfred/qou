---
# qou-m4fp
$schema: bean/1.0.0
title: 'V2: fix the framing convention — CWF decides whether T(t) is the writhe in disguise'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-10T18:23:24Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2g5
targets:
    - 'def:strand-twist-datum'
---

Calugareanu-White-Fuller: Lk = Tw + Wr (in-corpus at helicity-conservation.md;
Moffatt-Ricca uploaded at 2988eb82). Under a FIXED framing, Tw and Wr are NOT
independent. So the chapter's ribbon-framing-twist candidate T(t), advertised as
'independent of the writhe', may be the writhe in disguise. Decision table:
  Seifert framing   (Lk=0)   => Tw = -Wr   -> T(t) IS writhe-determined; candidate COLLAPSES
  blackboard        (Lk=Wr)  => Tw = 0     -> T(t) identically 0; NO charge
  free/independent  (Lk free)=> Tw free    -> works, but T(t) is then a free label (the
                                             fit risk already proved in TwistBatteryVacuity)
The framework must say which. This single question decides T(t)'s viability AND
whether L may use framing (qou-kl39). Kauffman (uploaded) is the other half: the
writhe is NOT an ambient-isotopy invariant (Reidemeister I shifts it +-1), so
'Y = f(writhe)' is ill-posed until the framing is pinned.

## Round 75 Progress (2026-11-17T11:49:05Z)
- Advanced in PR `litlfred/qou#8329` (branch `feat/round75-blocklen-equilateral-bondletter-descent-framing-43c1`, head `d2c6d3d8e433b1ecf3e00634b44d230b097bc7d3`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.

## 2026-12-15 — re-checked on main 13a638a0c2 (binding hand-off, thread "Probe lattice stiffness and anisotropy")
The corpus has picked a row of the decision table: def:strand-twist-datum (appendix-standard-model/strand-twist-datum.md) defines t as "an independent label on β, not the twist the ambient ribbon structure already carries", and the remark says it "is not a reading of the ribbon structure". That is the free/independent row: Calugareanu-White-Fuller does not collapse T(t) into the writhe, but T(t) is then a free label, so the fit risk recorded under TwistBatteryVacuity is the live question. What remains open is not which framing, but whether a free integer label per strand can carry charge without selection. That is a math and content call for the owner, so this stays todo. Related: qou-kl39.
