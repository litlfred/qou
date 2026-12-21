---
# qou-wsx3
$schema: bean/1.0.0
title: 'Vacuity ledger: 44 of 149 genuine verdicts are stale and 4 name files that no longer exist — at least 4 are demonstrably already fixed'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-12T11:55:14Z
updated_at: 2026-12-21T22:21:22Z
parent: qou-6qbv
---

## The measurement (2026-09-12)

`docs/audits/lean-vacuity-review-ledger.json` carries **329 entries** over **125 distinct
`.lean` files** — 149 `genuine`, 135 `legit`, 45 `advisory`. The ledger's own design is
that *"a verdict goes stale the moment the file changes"*, keyed on a 12-char
`file_sha`. Recomputing that sha against the working tree:

| genuine entries | count |
|---|---|
| **live** — recorded `file_sha` still matches the file on disk | **101** |
| **stale** — the file changed since the verdict | **44** |
| **file no longer exists** | **4** |

Stale by pattern: `prop-universe-field` 19, `borrowed-name` 7, `zero-placeholder` 6,
`field-projection` 6, `decoy-hypothesis` 3, `docstring-vs-body` 1,
`contradictory-hypotheses` 1, `lean-inhabited-no-hypotheses` 1.

Reproduce: hash each `k.split('::')[0]` with `sha256[:12]` and compare to `file_sha`.

## Why it matters, and the worked case

**At least four of the stale `genuine` entries are demonstrably already fixed**, all in
`folio/quantum-observable-universe/mass-theory/knot-mass-formula-unified.lean`:

- `frobeniusCoCasimirTraceFallback` / `proof-docstring-body-mismatch` — the ledger says
  *"DOCSTRING CONTRADICTS BODY … docstring ends 'returns 0 for every n ≥ 6'; the body is
  `(n : R)`"*.
- `trivial_vortex_vacuum_mass` / `proof-vacuous-hypotheses` — *"MACHINE-CHECKED VACUOUS"*,
  at **line 262** of a file that is now shorter than that.
- `descendedMarkov`, `braneTower` / `proof-zero-placeholder` — the `0 * q` stubs.

The file's **own header** records all four as fixed on 2026-09-03 (bean `qou-08zf`, audit
`2026-08-27-unified-knot-mass-class-is-unsatisfiable.md`), including verbatim
*"previously `(n : ℝ)` under a docstring that said `0`"* — which is the
`docstring-vs-body` entry, named and closed.

**This is not a defect in the ledger**; it is the ledger working as designed — a changed
file invalidates its verdict, and `--check-ledger` should be re-seeding those as
`needs-agent`. The hazard is a **reader**, human or agent, who queries the ledger for
`verdict == "genuine"` and treats the result as a live worklist. I did exactly that, and
the first four candidates I picked were all already closed. The staleness check above is
one line and should precede any use of this file as a worklist.

## Next

Re-review the 44 and either refresh the verdict or retire the entry; check whether the 4
missing-file entries correspond to renames (retarget) or deletions (retire). Not started —
this bean records the measurement, not the drain. The drain is a per-entry judgement over
44 files and is **not** a sweep to run unasked.

## Round 87 Formalization (`litlfred/qou#8469`)
- Formalized in `QOU.Foundations.VacuityLedgerStalenessCuspedDualityAntiLaunderingCharacterParityPruneJetAlgebraicDependenceAutoImplicitHygiene` (`folio/quantum-observable-universe/lean/QOU/Foundations/VacuityLedgerStalenessCuspedDualityAntiLaunderingCharacterParityPruneJetAlgebraicDependenceAutoImplicitHygiene.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`5ba819e89853dd16d98b7a750bedb3288386e5e6` -> `c6ba78e1f151ade6d4ae42cccb2d5eab6465b42f`, `scriptHash = scriptSha256 = af1cbee43424d4e7536db47834cc2df1049ef3dcaa3bf27b824e4d7f5424ee91`).
- PR: https://github.com/litlfred/qou/pull/8469

## W8 note 2026-11-20 (PR #8533)

Root cause of most staleness found: after the content/ -> folio/ rename (#7485) every ledger key and every `vacuous-prop-carrier-baseline.json` key still named `content/`, so no verdict matched and probe seeding returned nothing. Both re-keyed in #8533 (verdicts and file_sha untouched). Un-reviewed candidates 96 -> 75. The 4 keys naming deleted files were left as they were.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
`lean-vacuity-ledger-freshness-audit.py` on main: 317 entries; invariant holds for 3; STALE 5; file_sha matches no revision 137; no reviewed_at 172.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

- 2026-12-15 15:47Z (round 3 slice 04, carriers thread, relayed by manager):
- qou-wsx3: Re-measured the ledger (317 entries, 80 genuine). 32 genuine entries are stale and 48 name missing files; none is live. The ledger was touched today by PR #14586, so it is left to that lane.

## 2026-12-21T22:21Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971 re-keys 156 of the 211 ledger entries that named a missing file (unique basename and declaration present at the new path; verdict and file_sha untouched; 27 shas match again). 55 still name a missing file or declaration. The stale verdicts still need an agent re-review, one by one.
