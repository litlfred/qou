import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-action-jet-sequence",
  title: "The truncated action changes by the trace on each new jet piece",
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.ActionJet.trace_blockTri" },
  uses: ["def:truncated-action"],
  tags: ["action", "trace", "jet", "additivity"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean (sibling `.lean`, no sorry): the module model over a commutative ring. For finite free M₁ = A≤J and M₂ = gr_{J+1}, a block upper-triangular endomorphism of M₁ × M₂ has trace tr a + tr d (trace_blockTri); the off-diagonal part has trace zero by trace_comp_comm'. The categorical statement, for biproducts in a preadditive monoidal category with biadditive ⊗, is not formalised." },
  ],
});
