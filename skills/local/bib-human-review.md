---
name: bib-human-review
description: >
  qou overlay of the folio-assistant-core `bib-human-review` skill: have a
  person check each reference against its source. Use when auditing the
  review status of the bibliography, ingesting an uploaded paper's results or
  preparing a physical-review issue. Holds only qou's status store, folders
  and issue details.
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Human review of the bibliography (qou overlay)

**Follow the core skill first:**
[`folio-assistant-core/skills/library/cataloguing/bib-human-review.md`](../../folio-assistant-core/skills/library/cataloguing/bib-human-review.md)
(`skill_fetch("bib-human-review")`).
It has the audit, the ladder for acquiring a source, the issue layout, the
hand-off and the guardrails. This file holds only what is qou's; where the two
differ on a qou rule, this file wins. Read `content/` in the core skill as
`folio/`.

## Where things are in qou

| Core skill | qou |
|---|---|
| status file `references.review.json` | the attestation store's `bib-human-review` family, one file per reference: `test/attestations/bib-human-review/reference/<id>.attestations.json` (moved from `folio/schema/references.review.json` on 2026-10-05, hashes unchanged) |
| reading or editing that file | only through `readHumanReviews` / `writeHumanReviews` in `cat-harness-tools/schemas/library/bib-attestations.ts` |
| `uploads/`, for sources | `library/` |
| assign the repository owner | assign `litlfred` |
| the photo hand-off | [`bib-photo-ingestion-watcher`](bib-photo-ingestion-watcher.md) |

The design of record is
[`2026-06-08-bib-human-review-workflow-design.md`](../../docs/workplans/2026-06-08-bib-human-review-workflow-design.md)
and the issue template is
[`bib-physical-review.md`](../../.github/ISSUE_TEMPLATE/bib-physical-review.md).

**The automated check does not run in qou at present.**
`cat-harness-tools/pipeline/validate-references-human-review.ts` stops with
"Reference registry not configured", because no qou entry point loads qou's
references into it, as
[`run-validate-references.ts`](../../scripts/run-validate-references.ts) does
for the other bibliography check. Read the status with `readHumanReviews`
until there is one.
