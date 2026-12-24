# Per-block QA data (`qou-block-qa/v1`)

Every content block has a sidecar `<block>.qa.json` beside its `.ts`/`.md`, holding the
verdicts of each review criterion: scripted checks and agent reviews (narrative proof
↔ Lean, statement integrity, one voice, Milnor exposition, devil's advocate). The writer
`scripts/block-qa-export.py` reads all sidecars and publishes them in three forms. It
never changes a sidecar.

## Where it lands

| Where | Path | Who reads it |
|---|---|---|
| qa-reports branch (`cat/cat-harness/qa-reports`) | `main/<sha>/qou/test/results/block-qa/` | the integrated QA page, section "Block QA" |
| paper site (gh-pages) | `/qa-data/block-qa/` | the per-block QA panel |
| local checkout | `test/results/block-qa/` (gitignored) | agents |

`scripts/qa-publish-local.sh` (run by `scripts/publish-main-local.sh` after each merge)
writes the branch copy. `publish-main-local.sh` then copies the same tree into the site.

## Files

- `index.json`: `{ "$schema": "qou-block-qa-index/v1", "commit", "families", "blocks": { "<label>": { "slug", "kind", "status", "verdicts", "md" } } }`.
  Look up a block by its label (for example `prop:foo`). The slug names its file.
- `blocks/<slug>.json`: one block. Example, shortened:

```json
{"$schema":"qou-block-qa/v1","label":"prop:bloch-group-quotient-construction","kind":"proposition",
 "paths":{"md":"folio/.../bloch-group-quotient-construction.md","lean":"folio/.../bloch-group-quotient-construction.lean"},
 "status":"fail","verdicts":{"pass":62,"fail":1,"unknown":26,"n/a":12},
 "criteria":{"proof-narrative-lean-equiv":{"family":"proof-lean","result":"fail","fresh":true,
   "reviewer":"agent","reviewer_id":"agent:sidecar-review-2026-11-15","reviewed_at":"2026-11-15","notes":""}}}
```

- `criteria/<criterion>.json`: one criterion across all blocks, with `counts` in the shared
  QA vocabulary (`pass`/`warn`/`fail`/`unknown`), `stale`, and `by_reviewer`
  (`agent:pass`, `script:fail`, ...). This is what the QA page counts.

## Meaning of the fields

- `result`: the latest verdict as recorded: `pass`, `warn`, `fail` or `n/a`.
- `fresh`: the verdict carries a `field_hash` and is not marked `[EXPIRED-...]`, so it judges
  the block as it was reviewed. A verdict that is not fresh judges an older version of the
  block.
- `verdicts` / `counts`: a stale verdict counts as `unknown`, never as its old result, so an
  expired pass never reads green.
- `status`: the worst fresh result of the block, ignoring `n/a`. It is `unknown` if the block
  has no fresh verdict.
- `notes`: kept only for non-pass verdicts, cut to 400 characters.
- `family`: the grouping shown on the page:

| Family | Criteria |
|---|---|
| `proof-lean` | `proof-narrative-lean-equiv`, `proof-statement-integrity`, `da-lean-narrative-divergence`, `lean-*` |
| `proof-integrity` | other `proof-*` |
| `statement` | `wall-side-*`, `voice-statement-*`, `clarity-*` |
| `one-voice` | `voice-*`, `trap-*` |
| `exposition` | `expo-*`, `milnor-*` |
| `q-usage` | `q-usage-*` |
| `glossary` | `glossary-term-coverage` (computed from the source by `scripts/glossary-coverage-qa.py`, not kept in a sidecar, so always fresh; advisory, it does not change a block's `status`) |
| `other` | everything else |

The index and block files say `verdicts`, not `counts`, so the QA page counts each verdict
once, from `criteria/`.
