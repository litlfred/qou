---
# qou-jetg
$schema: bean/1.0.0
title: 'Prove dim G >= 1 iff Lie(G) is nonzero, truncation and TG = G x Lie G (prop:jet-prolongation)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T09:07:00Z
parent: qou-pcit
---
qou-h7tg was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
`tangent_no_integral_of_isUnit` assumes a nonzero tangent vector at the unit. Missing: for G of finite type in characteristic zero, dim G >= 1 gives Lie(G) nonzero (smoothness, Cartier); the truncation; the semidirect product.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Free when filed (gerbes cluster).

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-23T00:50Z claimed and proved
Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW. Branch `claude/jet-prolongation-complete`, head 5a921a5feb (main merged in).

- `MathlibExt.JetProlongation.jet_prolongation`: truncation, Hopf structure and splitting, TG = G ⋉ Lie(G) with the adjoint action, naturality, no nonzero left or right integral when dim G >= 1 in characteristic zero. Standard axioms only; smoothness and Cartier's theorem are not needed.
- Independent agent review: warn at 2eeb052370, pass at 6584280b51; both recorded in the attestation store.
- Next: full ratchet comparison, owner card, PR.

2026-12-23 09:07Z: completed. PR https://github.com/litlfred/qou/pull/18060 is merged.
