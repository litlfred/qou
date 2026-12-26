# Lean proof infrastructure rule

The rule is in the science layer's skill
[`lean-discipline`](../../folio-assistant-sci/skills/content/authoring-math/lean-discipline.md)
(`skill_fetch("lean-discipline")`), with qou's additions in
[`qou-lean-rules`](../../skills/local/qou-lean-rules.md). In short:

1. **Missing library support is not a gap.** Write the helper lemma, limit,
   continuity result or derivative bound, in the file or in a nearby
   `MathlibExt/` module. Do not add the conclusion as a class field, and do not
   just file a bean.
2. **File a bean only** for an open conjecture, or for a proof that needs 500
   or more lines of new theory.
3. **Never turn a `sorry` into an `axiom`**, nor into `Decidable.decide`,
   `native_decide`, `exact?` or `admit`. The gap stays visible as `sorry` until
   there is a proof.
