---
# cj2d5
$schema: bean/1.0.0
title: 'Conjecture carrier: BorelZagierQouVolumes (BorelZagierQouVolumes.lean) — §3b, framework/substrate §3b carrier'
status: in-progress
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T12:19:39Z
parent: qou-cv7z
---

§3b conjecture-class Lean carrier `instance : BorelZagierQouVolumes := sorry` at folio/quantum-observable-universe/lean/QOU/Archimedean/BorelZagierQouVolumes.lean:45. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Progress Update (2026-11-18 — Round 66, PR #8415)

- Added conditional non-vanishing theorems (`vol41_ne_zero`, `vol52_ne_zero`, `volBorromean_ne_zero`), pairwise rational-ratio exclusions (`vol41_ne_rat_smul_vol52`, `vol52_ne_rat_smul_volBorromean`), and rational linear combination injectivity `rat_comb_inj` in `QOU/Archimedean/BorelZagierQouVolumes.lean` (PR litlfred/qou#8415).

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** §3b open-conjecture carrier; no retired premise found; never closed (rule 13a).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 05:45Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' to audit the carrier.

## 2026-12-27, audit (thread "Prove Bloch group and Borel regulator results")
- The class `BorelZagierQouVolumes` has an instance (volumes 1, t, t^2 with t the Liouville number), proved in Lean. It says nothing about the hyperbolic volumes. The block already points to the right statement, `QOU.Transcendental.Volumes.QOUVolumesLinIndep`, which stays open.
- The text is wrong where it says that linear independence implies irrationality (single-volume-irrationality, borel-zagier-qou-volumes, the chapter introduction, and the 2026-11-28 audit note "at least as hard as the irrationality of G"). One of three independent numbers can be rational.
- Corrections are prepared; the owner has a card. No pull request is open.

## 2026-12-27, owner answer
Owner chose "Correct and retire, merge when green". Issue #20542. The class is in fsh-guts at `retired-lean/borel-zagier-qou-volumes-2026-12-27/`. The commit is ready and all merge checks pass; the pull request opens from `claude/project-thread-9aspad` after #20510 lands. The patch and the pull request text are in the project files, `bloch-group-drafts/cj2d5/`.

Pull request #20609 opened 2026-12-27 at e271f83b1d and handed to the merge queue. The conjecture itself (QOUVolumesLinIndep) stays open.



## 2026-12-27 11:39Z audit done
The class BorelZagierQouVolumes took free real numbers, so any three independent numbers satisfied it. The owner chose to retire it; it is in fsh-guts. The right statement, QOUVolumesLinIndep, was already in Lean and stays open. The paper's claim that linear independence implies irrationality was false; it is corrected in litlfred/qou#20609 (merge queue). Close this bean when that merges.

## 2026-12-27 — PR 20609 merged
The class BorelZagierQouVolumes is retired and the four texts are corrected on main (f41fe76ab8). Issue #20542 closed. The conjecture itself, linear independence of the volumes over Q (QOUVolumesLinIndep), stays open. https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD
This is the only work item that tracks conj:borel-zagier-qou-volumes (qou-9595 was folded into it), so it stays open. Claim released.



## 2026-12-27 12:19Z
litlfred/qou#20609 is merged. This bean stays open: qou-9595 was folded into it, so it is the only item tracking the open conjecture QOUVolumesLinIndep. The claim of 'Prove Bloch group and Borel regulator results' is released.

## 2027-01-01T18:30Z — claimed and sorted (thread "5₂ Kashaev: algebraic route and horn split")
borel-zagier-qou-volumes → stays a conjecture (real open). Full list: /mnt/project-files/b9cj-prs-2027-01-01/three-groups-verdicts.md. Relabel PR waits on Carl's card.
