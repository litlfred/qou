---
# qou-x78p
$schema: bean/1.0.0
title: 'Dangling references: 82 lean.ref / label refs, 86 broken relative links, 12 missing computation scripts, 4 missing citation keys'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - orphan-census
created_at: 2026-10-04T15:31:23Z
updated_at: 2026-12-21T22:21:22Z
parent: qou-hqo3
---

30 lean.refs resolve to nothing, 17 name a module, 26 namespace mismatches, 9 dangling labels; 23 links are just the wrong ../ depth; missing cite keys bokut1978, faddeev1996, manuscript, milnor1950; 4 prose macros exist only in main.tex (pp, bigbowtie, varTheta, yng).

Found by the orphaned-content census 2026-10-04 (inventory: 3,383 rows). Report only: no math or physics content is to be changed; this item links, builds or places existing content.

PROGRESS 2026-11-15 (branch claude/exposition-refs-render-2026-11-15): re-measured on main e67273779. Broken relative links in folio/quantum-observable-universe/**/*.md: 157. Fixed 133 whose target exists under a unique basename (wrong depth or pre-move dir). 24 remain whose target exists nowhere (missing probes/witnesses, 5 missing .lean siblings, ../braids-and-knots/ew-interface-knot.md). Unregistered cite keys in .ts/.md: milnor1950 (4), faddeev1996 (2), manuscript (2), bokut1978 (1). Anchor links to undefined labels: def:markov-trace, ssec:proton-radius, witness:y-lambda-jones-markov, witness:alpha-k-jones-markov-h3. Lean -- Ref: [manuscript] occurs 2074 times and is not a registered key (self-citation is leitner2026).

## 2026-11-21 — paper-structure drain (https://claude.ai/code/session_01Qmmkt8R1YXFpKDbBiKB3hh)

Re-measured 2026-11-21: 22 broken relative links. 13 retargeted (unique-basename targets) on branch claude/paper-structure-drain-2026-11-21. 9 left whose target exists nowhere. milnor1950 now registered; faddeev1996/bokut1978 unused; 'manuscript' still in 7 block files.

Report: docs/audits/2026-11-21-paper-structure-bean-drain.md on branch claude/paper-structure-drain-2026-11-21.

Ruling check (owner-rulings.md on main 2ae54ab401, 2026-11-21): no superseded premise (photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ = 2 − h⁴, fitted values in proofs) is used by this bean's finding.

Progress 2026-12-15 (milestone drain qou-sfms, batch C): re-measured on main @ba19585. 20 broken relative links remained in folio/quantum-observable-universe/**/*.md, all to moved blocks; fixed in PR #14489 (issue #14488), head 8bf7e0ea1b61. Still open: cite keys with no folio/references entry: constantin1993 (2), beiraodaveiga2002 (4), enciso2017 (2), ebin-marsden1970 (1), wigner1939 (1).

2026-12-15: PR #14489 merged (the 20 link fixes). Remaining: the five missing cite keys.


2026-12-15 round 2: PR #14603 repoints 3 lean.ref values and 11 single-target MISREF source paths (head 08169ea8). Remaining: 7 two-target MISREF, 33 ROT, 61 RECORD (scripts/dead-lean-pointer-audit.py), 3 unresolved refs (a class field, two glossary.json entries).

2026-12-15 13:35Z thread "File and reconcile unfiled and exposition beans": PR #14603 merged (issue #14601): the dangling lean.ref part. Three refs repointed and 11 MISREF path comments fixed; unresolved Lean refs 6 → 3 (BraidKnot.GBResidueSpectralSum.spectral_decomposition, CyclotomicPrincipalPart, SortingColorEnergyGap). Broken links, missing scripts and cite keys not re-measured, so the bean stays open.

- 2026-12-15 15:47Z (round 3 slice 04, carriers thread, relayed by manager):
- qou-x78p: There are still no sources for constantin1993, beiraodaveiga2002, enciso2017 and ebin-marsden1970.

## 2026-12-21T22:13Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971 (issue #16970): 15 relative links to moved blocks repaired; 0 broken relative file links left in the paper (`.md`). The five cite keys named on 2026-12-15 are all in folio/schema/references.ts now. Remaining: 7 two-target MISREF, 33 ROT, 61 RECORD (scripts/dead-lean-pointer-audit.py).

## 2026-12-21T22:21Z (thread "Work the backlog, lane 1 of 3 (evening)")
Correction to the note above: PR #16971 carries 9 of the 15 link fixes. The other 6 sit in 4 result blocks (quark-top-row-from-weight-symmetry, quark-word-mass-determinant, cpt-d6-d7-d8-closure, p-from-braid-mirror); editing them makes the narrative-Lean agreement verdict stale, so apply them the next time those blocks get an independent agreement review. Targets: particles-defined/{up,down}-quark.md and nuclear-interactions/c-from-color-flavor-swap.md.

## 2026-12-22T10:15Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971 merged: 9 link fixes on main.
