---
name: python-api-docs
description: Python API pages + cleanup thread (2026-12-04): issue qou#11252, pdoc design, shares Rust tag family and KG constants tables
metadata:
  type: project
---
User asked 2026-12-04 for Python API rendering mirroring the Rust API docs, plus "needs cleanup and refactor" of the core Python libs.
Issue litlfred/qou#11252. Design + mockups: /mnt/project-files/python-api-docs/ (design.md, before/after PNGs).
Plan: pdoc at /en/python-api/ in site chrome, shared API hub with Rust; same tag family as Rust thread (lean-ref:, source: qou:def:/cite:/term:, satisfies: req:, data-ref: qou.library.<entry>.<slug>) via scripts/lean-ref-check.py; one Python reader over library/<edition>/values.json shared with Rust qou-constants (PR 11248).
Packages: qou-substrate, pyhecke, qou-mass (_internal is generated), witness-schema. Refactor must not change numbers; value/code changes need user OK.
Related [[schema-lean-binding]].

2026-12-04: Canonical CODATA for qou is library/codata-2022/values.json (PR 11248). `scripts/ingest-reference-datasets.py --check` fails if qou_substrate/data/allascii.txt or the mounted folio-assistant-sci copy differs. The Python reader (PR 3) points there. Open: M_N_MEV_STR mixes AME2020 with the CODATA-2022 u (deliberate); needs a user decision before any value change.
