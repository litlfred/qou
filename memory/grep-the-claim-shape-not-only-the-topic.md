---
$schema: folio-memory/v1
id: grep-the-claim-shape-not-only-the-topic
label: trap
summary: "grep the claim SHAPE, not only the topic"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Four conflations reached durable artifacts in one session (2026-08-15), each
having survived a topic-grep. Read the declaration's **type**, and check:

1. **One proposition, or a family?** (`kappa_vanishes : ℕ → Prop` is indexed.)
2. **Pointwise, or the universal closure?** (`v ↔ ∀P, Pred P` is trivial.)
3. **Shared type, or shared instance?** (two legs at different values.)
4. **Set-level premise, truth-value conclusion?** (independent claims.)

Also check the **binder generality** — it decides scope. Worked 2026-08-30:
`b3_eq_zero_ofBondFunctional (f : R → R) (μ : Fin 4 → Fin 4 → R)` quantifies
over *every* bond functional and allows *bond-dependent* weights, so it excludes
a whole assembly class, not one ansatz — but `Fin 4` fixes `A = 4`, so "for all
`A`" is not what was proved.

Criterion `da-arity-conflation` in
`.claude/skills/local/devils-advocate-watcher.md` carries the worked
examples and why a machine checker cannot do this.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/memory-traps.md` (owner card "Traps and stable facts only")._
