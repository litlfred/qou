---
name: proof-gap-audit
roles: [reader, collaborator]
description: >
  qou overlay of the folio-assistant-sci `proof-gap-audit` skill: audit
  proofs and the network of proofs for gaps. Holds only qou's corpus check
  examples, its graph tools and the record of past false findings.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Gap Audit (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-gap-audit.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-gap-audit.md)
(`skill_fetch("proof-gap-audit")`).
It has the gap classes A to K, the anti-hallucination protocol, the phases and
the report format. This file holds only what is qou's; where the two differ on
a qou rule, this file wins. Read `content/` in the sci skill as `folio/`.

## Where qou keeps the rules the sci skill names

| Sci skill | qou |
|---|---|
| `-- Ref:` on every `sorry` | [`qou-lean-rules`](qou-lean-rules.md) §1; a `routine` gap **must** still carry it |
| I. Conjectural propagation | [`qou-lean-rules`](qou-lean-rules.md) §3b |
| K. Pre-declaration corpus check | [`corpus-grep-checklist`](corpus-grep-checklist.md) |
| the gap-class rubric's source | [`2026-06-06-alphaproof-nexus-comparative-assessment.md`](../../docs/audits/2026-06-06-alphaproof-nexus-comparative-assessment.md) |

## Corpus check: where qou's answers hide

- In adjacent chapters: `brings-surface/inter-nucleon-channel-color-tube`
  answers a `mass-theory/` p/n question.
- In Python that already discharges the categorical content, for example
  `pn_convention="bring_color_weighted"` in `closed_form_tau_M.py`.

**Why this matters.** Three consecutive items in May 2026 (PRs
[#1515](https://github.com/litlfred/qou/pull/1515),
[#1532](https://github.com/litlfred/qou/pull/1532),
[#1543](https://github.com/litlfred/qou/pull/1543))
were declared open against a source file's status note; each was
found in subsequent reanalysis to be already implemented. Source
file status notes lag the corpus by weeks; the corpus is the
source of truth. Post-mortem in
[`docs/audits/2026-05-31-binding-magic-A-wireup.md` §"Why was the
resolution missed?"](../../docs/audits/2026-05-31-binding-magic-A-wireup.md).

## Verify every finding

This skill has a documented history of hallucinating findings (one
full-paper run produced a ~56% false-positive rate). Every finding
is checked with a file listing before it is reported: run
`find folio -name 'foo*'` (or `grep -rl "label.*\"prop:foo\"" folio/`) before
claiming that a cited block is missing. Common error: claiming that a block
like `genus-filtration-ideal-proof.md` exists when it does not. Three verified
gaps are better than 18 with hallucinations.

## Dependency graphs

```bash
nice -n 15 python3 computations/forward_ref_classifier.py
nice -n 15 python3 scripts/lean-kg-detangler.py --summary-only
```
