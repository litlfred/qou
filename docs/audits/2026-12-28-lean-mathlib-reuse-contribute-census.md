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

## Drain, 2026-12-29

All 82 `mathlib-fqn` hits and a seeded random sample of 40 of the 423
`mathlib-name` hits now carry a verdict in `docs/audits/lean-mathlib-qa/`.
Every verdict was READ against the Mathlib source at the pinned rev; none was
compiled. `--check`: 122 audited, 28 open proposals, 0 malformed.

| signal | audited | reuse yes | unsure | no | precision |
|---|---:|---:|---:|---:|---:|
| `mathlib-fqn` | 82 of 82 | 25 | 6 | 51 | about 30 % |
| `mathlib-name` | 40 of 423 (sample, seed 7) | 2 | 3 | 35 | about 5 % |

One contribute candidate: `extDeriv_extDeriv_apply`
(`QOU/Transcendental/MathlibExt/ManifoldForms/ExtDerivExtDerivApply.lean`),
the manifold form of d∘d = 0; Mathlib at this rev has only the normed-space
form. Target mathlib4.

What the precision means. Most hits are borrowed names: a bare root name
such as `inv_add_inv` or `degree_le_two` matches a Mathlib theorem with a
different statement. Conclusion-token similarity does not separate the two
classes (measured: overlapping distributions), so the signals stay as they are
and remain a triage queue, not a verdict. `mathlib-name` at about 5 % is
better read as a rename hint than a reuse hint.

Nothing in any `.lean` file was changed. Each reuse "yes" is a proposal; a swap
to the Mathlib lemma changes a proof and needs the owner's OK.

## Lean 4.35 re-check, 2026-12-29

After the merge of main (Lean v4.35.0, Mathlib 56a005855ea1), 2 of the 12
swapped files had become MathlibContrib import shims, so those swaps now live
only in litlfred/mathlib4. The other 10 were compiled with `lean`-direct on
Lean v4.35.0 against the Mathlib v4.35 oleans, building each file's local and
MathlibContrib cone from source: all 10 exit 0, none contains `sorry`. The five
Mathlib lemmas used (`continuousOn_list_prod`, `map_mul_eq_one`,
`sq_pos_of_pos`, `pow_mul_pow_eq_one`, `compl_ne_self`) exist unchanged and
undeprecated at that pin.
