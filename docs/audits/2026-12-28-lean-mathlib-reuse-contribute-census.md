# Lean Mathlib reuse / contribute: first census

**Date:** 2026-12-28. **Owner ask:** *"is there QA checks for 'can this proof use mathlib
core/contrib results or contribute to them'? should be on each lean block"*; card answer
*"Both: qou now, platform later"*.
**Tool:** [`scripts/lean-mathlib-qa-audit.py`](../../scripts/lean-mathlib-qa-audit.py), skill
[`lean-mathlib-qa-audit`](../../skills/local/lean-mathlib-qa-audit.md).
**Mathlib:** `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`, the `lake-manifest.json` pin.

## What existed before

No per-block check asked either question. The curator skill tells an author to search Mathlib
before writing a Tier-A lemma; `lean-best-practices-lint.py` checks Mathlib *style* (BP001-BP009);
`proof-pullback-audit` asks a general "simpler" question with no Mathlib signal. 353 `TODO
upstream` tags exist, in 37 files.

## Census

Command: `python3 scripts/lean-mathlib-qa-audit.py --census --mathlib <pinned src>` (45 s).
Scope: every `.lean` under `folio/` outside `.lake`, library modules and content-block siblings.

| Quantity | Count |
|---|---:|
| Lean files | 32,121 (1,171 content-block siblings) |
| theorems and lemmas | 179,336 |
| theorems with at least one signal | 57,401 |

| Signal | Axis | Theorems | Files |
|---|---|---:|---:|
| `mathlib-fqn` | reuse | 82 | 77 |
| `mathlib-name` | reuse | 423 | 355 |
| `pure-unplaced` | contribute | 18,046 | 2,265 |
| `untagged-tierA` | contribute | 39,111 | 8,451 |

Content-block siblings alone: 2,303 flagged theorems in 359 files, almost all `pure-unplaced`.

These are **signals, not findings**. The contribute counts are large because they are file-level
facts (no QOU import and no model vocabulary; no upstream tag) applied to every theorem in the
file. `mathlib-fqn` is the sharp one.

## First verdicts (read, not compiled)

| Theorem | Reuse | Note |
|---|---|---|
| `QOU/Core/HuygensTautochroneAndAbelCatalanBridge.lean` `succ_mul_catalan_eq_centralBinom` | **yes** | the Mathlib theorem, same name and statement, re-proved |
| `QOU/StandardModel/QOUSubstrateThermoAndQEDVacuumBridge.lean` `sq_pos_of_pos` | **yes** | private copy of Mathlib `sq_pos_of_pos`; the census shows three more copies in sibling bridge files |
| `QOU/StandardModel/F11YukawaCkmCrossSectorBridge.lean` `inv_lt_one_of_one_lt` | no | borrowed name, different statement; a rename would help |

Recorded in [`docs/audits/lean-mathlib-qa/`](lean-mathlib-qa/). No proof was changed: changing
Lean in a math file is the owner's call per PR.

## Not established

- The reuse signals are name-based. They cannot see a Mathlib result held under another name, so
  the 505 name hits are a floor on reuse candidates, not an estimate.
- The model-vocabulary filter is a regex over the file; its precision on `pure-unplaced` has not
  been measured.

## Next

1. Drain `mathlib-fqn` (82) first; then sample `mathlib-name` to measure its precision.
2. Once tuned, promote the two questions to per-block criteria in `folio-assistant-sci`
   (`lean-mathlib-reuse`, `lean-mathlib-contribute`), with this script's signals as the mechanical
   pre-filter. That needs write access to that repository.
