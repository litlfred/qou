---
# qou-tlsl
$schema: bean/1.0.0
title: 'Temperley-Lieb commutant: the sl_2 form of the theorem'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:56:00Z
updated_at: 2026-12-23T02:32:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
PR 17395 (bean qou-voa6, completed) proves TL_{m+1} = commutant of U_q(gl_2) on the tensor power. That the commutant of U_q(sl_2) is the same (K_1 K_2 acts as a scalar) is argued in the docstring of `MassLeftMulEndomorphism.lean` only.

Claimed by thread "Prove all temporarily approved results".

PROVED 2026-12-23: `QOU.SchurWeyl.tlEquivCommutantSL2` (`BraidKnotOctonion/TemperleyLiebCommutantSL2.lean`), over any field, every q that is not a root of unity; the gl_2 form in the same generality is `tlEquivCommutantGL2_notRoot`. Branch claude/project-thread-u2h2qw, waits for the owner's card.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## Done (2026-12-23)
Merged to main in PR 17834 at 01:34Z (owner card 2026-12-23 00:23Z, "Open it, merge when checks pass"). Issue 17833.
