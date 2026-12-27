---
$schema: folio-memory/v1
id: opaque-x-t-asserts-nonempty-t-and-that-may-be-the-conjecture
label: trap
summary: "`opaque x : T` ASSERTS `Nonempty T`, and that may be the conjecture"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`failed to synthesize Inhabited (GroupLikeDepth q 2)` on an
`opaque Li2_zeta_6 (q : R) : GroupLikeDepth q 2` is not a request for an
instance. An `opaque` constant of type `T` may only be introduced once `T` is
known non-empty, so declaring one **asserts inhabitedness globally**.

Measured 2026-09-04 in `gb-depth-period-correspondence`: the type's
non-emptiness is *exactly* the `sharpness` field of the file's own conjecture
class (`∀ n ≥ 1, Nonempty (GroupLikeDepth q n)`, traced in its docstring to
Borel's theorem). Supplying an `Inhabited` instance to satisfy the elaborator
would have made the file compile by assuming, unconditionally and outside the
class, the very thing every theorem in it is conditional on.

Before adding `Inhabited` to silence this: check whether the type's
inhabitedness is a conjectural claim somewhere in the same file. If it is, take
the element as a parameter and derive existence from the class instead. Note an
`opaque` FUNCTION into the type does the same thing as a constant.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
