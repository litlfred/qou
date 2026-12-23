---
# qou-grph
$schema: bean/1.0.0
title: qa-staleness never computes the `graph` hash, so all 9 graph-invalidated criteria are permanently stale by construction
status: completed
type: task
priority: high
tags:
    - close-candidate
    - reorg-2026-10-04
created_at: 2026-08-29T16:10:00Z
updated_at: 2026-12-23T22:29:57Z
parent: qou-5vkl
---

Found while draining `qou-g7z6`. Running `qa-sweep` over the
`mass-endomorphism` chapter moved the detangler family the WRONG way —
279 stale occurrences before, **1,134** after — while everything else
improved by 1,742. The regression is not a regression; it is a detector
that cannot report these criteria fresh under any circumstances.

## The mechanism, confirmed end to end

1. Nine criteria declare `also_invalidated_by: ["graph"]` —
   `detangler-no-forward-ref`, `-section-band`, `-no-xchapter-fwd`,
   `-archimedean-wall`, `-block-tanglement`, `-graph-energy`,
   `-topic-coherence`, `-no-dependency-cycle`, and
   `foreshadows-point-forward`.
2. `freshnessKeys(def)` returns `depends_on ∪ also_invalidated_by`, so
   for these it includes `"graph"`.
3. **`qa-sweep.ts` computes it**: imports `usesGraphHash` (line 129),
   calls it once for the walk root (line 286), and for
   `freshnessKeys(def).includes("graph")` writes the extra key into the
   entry's `field_hash` (lines 388–393). Verified on disk — a swept
   detangler entry carries
   `field_hash: {md, ts, lean, lean_statement, graph: "8dc1e98508e1"}`.
4. **`qa-staleness.ts` does not.** The string `graph` appears in that
   file **zero times**. It builds `const current = hashBlockFiles({md,
   ts, lean})`, with no `graph` key, and calls
   `summariseFreshness(report, current)`.
5. `entryIsFresh` then iterates `k = "graph"` and hits

       if (expected && !actual) return false; // file removed since audit

   `expected` is the hash the sweep just wrote; `actual` is `undefined`.
   Every such entry is read as *"the file was removed since the audit"*.

**9 criteria × 126 blocks = 1,134**, which is exactly the post-sweep count
measured. The arithmetic closes.

## Consequences

- **The detangler bucket cannot be drained by any number of sweeps.** A
  freshly-written, correct verdict is reported stale immediately.
- **Its count is not a backlog signal.** Any "N stale" figure for this
  chapter is inflated by 1,134 and always will be; a corpus-wide figure is
  inflated by 9 × (number of blocks).
- A reader comparing before/after a sweep sees the detangler family
  quadruple and reasonably concludes the sweep broke something. It did
  not: spot-checked at the entry, `detangler-no-forward-ref` moved
  `fail -> pass` on a genuine re-evaluation and `foreshadows-point-forward`
  went from ABSENT to a real `n/a`.

## The fix, and where it has to land

`qa-staleness.ts` should mirror what `qa-sweep.ts` already does: import
`usesGraphHash` from `./uses-graph-hash`, compute it once for the walk
root, and include `graph` in the `current` field-hash it passes to
`summariseFreshness`. A few lines, and the two tools then agree.

**It cannot be done from this repo.** `folio-assistant/` here is a symlink
to a sibling checkout and is gitignored (`.gitignore:10`); the file lives
in `litlfred/folio-assistant`, which is outside this session's repo scope.
Whoever picks this up needs that repo attached.

**Do not "fix" it on the qou side** by hand-editing sidecars, dropping the
`graph` key from entries, or removing `also_invalidated_by: ["graph"]` from
the registry. The graph dependency is correct — a detangler verdict really
is invalidated when the `uses[]` graph changes, which is why the sweep
records it. The defect is only that the *other* tool never learned to
compute it.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — fix opened (thread "Restore repository stability")
Platform PR https://github.com/litlfred/cat-harness-tools/pull/2647: qa-staleness computes usesGraphHash(rootAbs) and adds `graph` to the current field hash. Measured on qou authors-note right after a 2-criterion detangler sweep: 5/5 stale before, 5/5 fresh after. Reaches qou at the next cat-harness-tools re-pin. Known limit left open: the graph hash depends on the walk root in both tools, so a chapter-level sweep read by a paper-level scan still reads stale. Close this bean when #2647 merges and qou is re-pinned.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 re-measured (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): the pinned cat-harness-tools checkout still has no graph key in pipeline/qa-staleness.ts, so the fix (cat-harness-tools PR 2647) has not reached qou. Still blocked on that merge and a re-pin.

## 2026-12-22 — not in the pinned platform yet
The mounted cat-harness-tools `pipeline/qa-staleness.ts` has no `graph` hash, so PR #2647 has not reached qou. This thread cannot read that repository. Left with the cross-repository items.

2026-12-23 (thread "Clear the stabilization platform chores"): reproduced on current platform main with cat-harness-tools #2647 applied: after a two-criterion detangler sweep of authors-note, 5 of 5 blocks stale before and 5 of 5 fresh after. #2647 is marked ready and merges when its checks are green (owner 2026-12-23 15:59Z). It changes no accuracy or predicted value. Closes when qou's version update carries it; the known limit (the hash depends on the walk root) stays open.

2026-12-23: done. qou #18478 (merged 22:20Z) takes cat-harness-tools cbcad406e164, which holds #2647: the staleness hash follows the graph. Known limit, not part of this bean: the hash depends on the walk root.
