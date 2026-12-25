---
name: proposition-consolidation-audit
roles: [reader, collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `proposition-consolidation-audit`
  skill: find propositions, theorems and lemmas that repeat one another and
  should be one result with corollaries. Holds only qou's Recycle Bin and
  owner-consent rules, its search patterns and a worked example.
allowed-tools: Read Edit Write Bash Grep Glob Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proposition Consolidation Audit (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proposition-consolidation-audit.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proposition-consolidation-audit.md)
(`skill_fetch("proposition-consolidation-audit")`).
It has the signals H1 to H5, the procedure, the three patterns for applying a
consolidation and the anti-patterns. This file holds only what is qou's; where
the two differ on a qou rule, this file wins. Read `content/` in the sci skill
as `folio/`.

## Nothing is deleted, and the owner decides first

This replaces "delete" and `git rm` wherever the sci skill has them (Pattern B
steps 1 and 2, Pattern C step 3, and the "Delete" option on a finding).

Owner, 2026-12-03: fsh-guts is the Recycle Bin; never delete; no agent deletes
KG content without the owner's explicit consent
([`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md)). Patterns A, B and C all
change content, so each is put to the owner first
([`ask-owner-before-changing`](ask-owner-before-changing.md)), on a card that
follows [`author-decision-card`](author-decision-card.md).

1. **`.ts`/`.md`/`.qa.json`/`.jsonld`**: `scripts/retire-to-fsh-guts.sh --dest retired-blocks/<chapter> --strip <chapter-dir>/ --reason "consolidated into <parent>" <files>`.
2. **`.lean`** (if no other content cites it): retire it the same way.

## Search patterns for qou's notation

- **H1.** Add qou's own wordings to the grep: `trivial-interface specialisation`,
  "specialise … to the trivial interface", "$I = \mathbf{1}$ case of `prop:Y`"
  and "setting $n_i = 3$ in `prop:Y`".
- **H2.** Also treat $A$, $Z$ and $N$ as bound names when normalising. Blocks
  that share the Hecke-character pattern `χ^X(Y) = Σ c · Π χ^a(b)` belong in
  one group.

```bash
grep -nE "specialisation of|special case of|corollary of|specialising|trivial-interface specialisation|specialise.*to (the trivial|I =|\\\\mathbf\\{1\\})" \
  folio/quantum-observable-universe/<chapter>/*.md
```

## Worked example

`/proposition-consolidation-audit mass-theory mass-endomorphism` found:

- **H1.** `prop:lr-tensor-character-bridge` says "trivial-interface
  specialisation of (Hecke branching trace decomposition)". Proposed: demote
  it to a corollary of `prop:hecke-branching-trace-decomposition`.
- **H2.** `prop:lr-tensor-character-bridge` and
  `prop:free-config-chi-lr-equivalence` share the boxed identity
  χ^λ(Π β_k) = Σ c^λ_{μ_*} Π χ^{μ_k}(β_k); the second is the n_i = 3
  specialisation of the first. Proposed: retire it and absorb its narrative.
- **No action.** `prop:hecke-baer-star-generic` says "Generic case of …" but
  already cites the parent in `uses[]`.
