---
name: failing-python-test
description: >-
  File, or read back, a `failing-python-test` feedback issue on qou: a wrong number, precision loss or broken producer, shown by a failing test. The record's
  contract is schemas/feedback-kinds/failing-python-test.schema.json and its form is
  .github/ISSUE_TEMPLATE/failing-python-test.yml. Use when a reader or agent reports one, or
  when triaging an issue labelled `evidence:python`.
roles: [reader, collaborator]
input: schemas/feedback-kinds/failing-python-test.schema.json
output: schemas/feedback-kinds/filed.schema.json
---

# failing-python-test

Owner, 2026-12-11: *"use templates … a nicer interface to collect feedback
for issue. each feedback type skill w/ contract, tool github issue."*

| part | where |
|---|---|
| contract | `schemas/feedback-kinds/failing-python-test.schema.json` (JSON Schema; its properties are the form's field ids) |
| form | `.github/ISSUE_TEMPLATE/failing-python-test.yml`, label `evidence:python` |
| panel button | **🐍 Failing Python test**, from `.github/feedback-panel.json` |
| transport | GitHub issues: the panel's prefilled form for a reader; `gh issue create --template failing-python-test.yml` or the structured-submission tool (folio-assistant-core `scripts/github-issue-transport.ts`) for an agent |

## What it carries

A wrong number, precision loss or broken producer, shown by a failing test. Fields: `target` (the path under computations/ or the block label; the panel fills the block label), `test` and `output`, all required. The panel also knows
`content`, `section` and `url`, which the contract allows.

## Filing

A reader presses **🐍 Failing Python test** in a block's panel (✎ Improve) on the site: the
form opens on GitHub with the block filled in. An agent files under the
account of the person running it, says so in the text, and keeps the body to
the form's sections so it is read back the same way.

## Triage

Run the test on main first. A confirmed failure is fixed at the producer, never by loosening the test, and the fix PR links the issue. Numerical claims use mpmath; no fitted or empirical value may enter a formal proof to make a test pass.

## Changing it

Change the form and the contract together: every form field id is a
property of the contract, and every required field is required in both.
