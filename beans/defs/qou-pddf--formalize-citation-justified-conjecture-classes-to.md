---
# qou-pddf
$schema: bean/1.0.0
title: Formalize citation-justified conjecture classes to Lean (published papers ≠ infallible)
status: scrapped
type: epic
priority: normal
tags:
    - formalization
    - conjecture-discipline
created_at: 2026-08-01T19:00:16Z
updated_at: 2027-01-01T05:18:00Z
parent: b9cj
---

A conjecture class justified ONLY by a literature citation (e.g. a published theorem cited in its docstring/audit) is a valid *interim* justification per §3b — but a citation is NOT a Lean proof, and not all published math/physics results are fully correct or fully applicable as stated. STANDING POLICY: every conjecture class whose sole justification is a citation should be tracked here for EVENTUAL Lean formalization of the cited theorem itself. Until then it stays an instance-less conjecture class (honest open state), never axiomatized as proved (§'Axiomatization is NOT a Proof'). Child tasks track specific citation-only conjectures.



## Reorganisation 2026-10-04

Now the epic for P2.CITE under UMBRELLA: open conjectures (formal mathematics only).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Two more citation-only classes proved. `LittlewoodMertens`: for every Dirichlet character, no zeros with Re s > r exactly when the twisted Mertens sums are O(n^s) for every s > r (issue #17810, owner card tapped, PR next). `FccLatticeGreen`: the lattice Green function exists and is unique in dimension at least three (issue #17815, owner card to follow).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

`LittlewoodMertens` is on main (PR #17840, merged 2026-12-23 01:01 UTC). Two more classes are proved and removed: `WeilCriterion` (Weil positivity implies RH, so `rh_iff_weilPositivity` is unconditional; issue #17865) and `SeminormalEigenvalue` (the largest hook length counts the distinct Jucys-Murphy eigenvalues; issue #17873). Both wait on one owner card. Citation-only classes left in this list: `HaberlandFormula`, `InghamLI`, `GrossKoblitz`, `StickelbergerTateType`, `WeilKloostermanBound`, `DeligneKoblitzOgus`.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-23 (lane: open conjectures). Three more cited classes are now proved in Lean, saved on local branches and offered to the owner on one card with Haberland (#17888): Koblitz–Ogus criterion (#17914, class DeligneKoblitzOgus removed); Gauss-sum criterion (#17932): the class StickelbergerTateType was FALSE (F_16, N = 5, m = [1/5] − 3[2/5]) and is replaced by a proved criterion over integral domains; Gross–Koblitz formula (#17959, class GrossKoblitz removed, MoritaGamma.gaussSum_eq in QOU/Transcendental/MathlibExt/GrossKoblitz/). Patch: /mnt/project-files/open-conjectures-lane/koblitz-ogus-stickelberger-grosskoblitz.patch. Standard axioms only.

- 2026-12-23 (thread "Prove cited information and knot results in Lean"): on main through PR #18092: Freedman-Larsen-Wang density, modularity and Verlinde formulas. PR #18155: quantum determinant and O_q(SL_n) for every n, and the twist of symmetric powers (the classes Sl2CasimirTwist and WeightTwist are now derived).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-pcit`). Standing policy merged into active `qou-pcit` (`provedIn` Lean formalisation epic, 81+ open items); redundant 0-child wrapper deprecated.
