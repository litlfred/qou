---
name: math-citation
description: >-
  File, or read back, a `math-citation` feedback issue on qou: a published result that contradicts a block, already proves it, or is missing. The record's
  contract is schemas/feedback-kinds/math-citation.schema.json and its form is
  .github/ISSUE_TEMPLATE/math-citation.yml. Use when a reader or agent reports one, or
  when triaging an issue labelled `evidence:citation`.
roles: [reader, collaborator]
input: schemas/feedback-kinds/math-citation.schema.json
output: schemas/feedback-kinds/filed.schema.json
---

# math-citation

Owner, 2026-12-11: *"use templates … a nicer interface to collect feedback
for issue. each feedback type skill w/ contract, tool github issue."*

| part | where |
|---|---|
| contract | `schemas/feedback-kinds/math-citation.schema.json` (JSON Schema; its properties are the form's field ids) |
| form | `.github/ISSUE_TEMPLATE/math-citation.yml`, label `evidence:citation` |
| panel button | **📚 Pinpoint citation**, from `.github/feedback-panel.json` |
| transport | GitHub issues: the panel's prefilled form for a reader; `gh issue create --template math-citation.yml` or the structured-submission tool (folio-assistant-core `scripts/github-issue-transport.ts`) for an agent |

## What it carries

A published result that contradicts a block, already proves it, or is missing. Fields: `block` (prefilled), `source`, `location` (theorem or equation AND page) and `bearing`, all required. The panel also knows
`content`, `section` and `url`, which the contract allows.

## Filing

A reader presses **📚 Pinpoint citation** in a block's panel (✎ Improve) on the site: the
form opens on GitHub with the block filled in. An agent files under the
account of the person running it, says so in the text, and keeps the body to
the form's sections so it is read back the same way.

## Triage

Check the cited location in the source itself before acting. Ingest the paper through the library skills (fair use only: attribution and a link, no full text), record the bearing on the block, and route a contradiction to the owner as a decision card.

## Changing it

Change the form and the contract together: every form field id is a
property of the contract, and every required field is required in both.
