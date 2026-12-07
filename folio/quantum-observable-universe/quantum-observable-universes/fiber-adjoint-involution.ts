import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fiber-adjoint-involution",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: the involution and traceless part are now proved, and the broken sibling is in fsh-guts.) The Lean declaration FiberAdjointInvolution is a structure holding the embedding P(V) → Ad(A) and the involution as fields; the self-duality A ≅ A^∨ induced by ∫_A, the embedding and the resulting observability condition are not derived." },
  ],
  lean: { ref: "qou:QOU.FiberAdjointInvolution.fiber_adjoint_involution", validation: "not_checked" },
  title: "Fiber--adjoint-fiber involution",
  uses: [
    "def:frobenius-pairing",
    "def:projective-line-object",
  ],
  proofs: ["prf:fiber-adjoint-involution"],
  examples: ["ex:fiber-adjoint-su2"],
  tags: ["involution", "adjoint"],
});
