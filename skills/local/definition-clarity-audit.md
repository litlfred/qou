---
name: definition-clarity-audit
roles: [reader, collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `definition-clarity-audit` skill:
  check that definitions and statements are clear, tight and free of
  interpretation. Holds only the owner's framing, qou's scanner and what its
  thresholds were calibrated on.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Definition and Statement Clarity Audit (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/definition-clarity-audit.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/definition-clarity-audit.md)
(`skill_fetch("definition-clarity-audit")`).
It has the audit parameters, the thresholds, the adjudication steps and the
fix for each parameter. This file holds only what is qou's; where the two
differ on a qou rule, this file wins. Read `content/` in the sci skill as
`folio/`.

The owner's framing (2026-06-26):

> *bold defined terms… there is a lot of preamble which should not be in defn…
> a lot of the definitions are long and very unclear… each thing should get its
> own definition… no multiple definitions in a content block… similarly,
> theorem/prop/lemma should have a no-rambling/tight-statement audit param…
> a theorem, prop, lemma, conjecture or similar statement should not have
> remarks or interpretation in them — it should be a follow-on remark… [each
> content block should follow the] style of a graduate-level formal math book.*

## The scanner in qou

`folio/pipeline/definition-clarity-audit.ts` is qou's own scanner, and the
only one: the platform has none.

```bash
bun run folio/pipeline/definition-clarity-audit.ts folio/quantum-observable-universe/<chapter>
```

- The `clarity-*` criteria are not in the platform's registry, so `qa-sweep`
  never runs them. Run the scanner by hand.
- It reports one criterion more than the sci skill lists,
  `clarity-anchor-colon`.

What its exclusions were calibrated on:

- **Bold headers do not count as several definitions** (2026-06-26): 59 of 59
  such reports were wrong. A stack of bold sub-sections is a matter for
  `clarity-defn-tight`.
- **Words of an inline proof do not count towards the statement**
  (2026-06-28): 71 of 86 major reports came from the proof, not the statement.
- **"Magic" is not hype here:** *magic number* is a standard term of nuclear
  shell theory.

## Where the text goes in qou

- **Interpretation** moves from a statement to a follow-on `remark` with
  `interprets:`, as [`qou-content-architecture`](qou-content-architecture.md)
  says. It is a content change, so the owner is asked first
  ([`ask-owner-before-changing`](ask-owner-before-changing.md)).
- **Audit or agent commentary** (formalisation grading, corpus history, bean,
  PR or path references) leaves the paper altogether:
  [`one-voice-audit`](one-voice-audit.md) Category L and
  `folio/pipeline/paper-commentary-audit.ts`.
- **A defined term** is best marked with `:defterm[…]{#slug}` and listed in
  `defines[]` ([`glossary-build`](glossary-build.md)). Bold is the minimum.
