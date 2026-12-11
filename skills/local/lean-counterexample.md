---
name: lean-counterexample
description: >-
  File, or read back, a `lean-counterexample` feedback issue on qou: a stated result is false or vacuous, shown by Lean. The record's
  contract is schemas/feedback-kinds/lean-counterexample.schema.json and its form is
  .github/ISSUE_TEMPLATE/lean-counterexample.yml. Use when a reader or agent reports one, or
  when triaging an issue labelled `evidence:lean`.
roles: [reader, collaborator]
input: schemas/feedback-kinds/lean-counterexample.schema.json
output: schemas/feedback-kinds/filed.schema.json
---

# lean-counterexample

Owner, 2026-12-11: *"use templates … a nicer interface to collect feedback
for issue. each feedback type skill w/ contract, tool github issue."*

| part | where |
|---|---|
| contract | `schemas/feedback-kinds/lean-counterexample.schema.json` (JSON Schema; its properties are the form's field ids) |
| form | `.github/ISSUE_TEMPLATE/lean-counterexample.yml`, label `evidence:lean` |
| panel button | **∀ Lean counterexample**, from `.github/feedback-panel.json` |
| transport | GitHub issues: the panel's prefilled form for a reader; `gh issue create --template lean-counterexample.yml` or the structured-submission tool (folio-assistant-core `scripts/github-issue-transport.ts`) for an agent |

## What it carries

A stated result is false or vacuous, shown by Lean. Fields: `declaration` (the Lean name or block label; the panel fills the block label), `snippet` and `output`, all required. The panel also knows
`content`, `section` and `url`, which the contract allows.

## Filing

A reader presses **∀ Lean counterexample** in a block's panel (✎ Improve) on the site: the
form opens on GitHub with the block filled in. An agent files under the
account of the person running it, says so in the text, and keeps the body to
the form's sections so it is read back the same way.

## Triage

Run the snippet against main with `-DautoImplicit=false` and `#print axioms` before acting. A confirmed counterexample demotes or fixes the result in a change set that links the issue; the result's status must not be left claiming more than Lean shows.

## Changing it

Change the form and the contract together: every form field id is a
property of the contract, and every required field is required in both.
