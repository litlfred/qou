import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-code-logical-dimension",
  title: "The $\\{5,4\\}$ map of Bring's surface gives a $[[60, 8]]$ code: eight logical bits",
  lean: { ref: "qou:QOU.BringsSurface.BringCodeLogicalDimension.bring_code_logical_dimension" },
  uses: ["meqou-foundations:def:brings-surface"],
  proofs: ["prf:bring-code-logical-dimension"],
  tags: ["brings-surface", "homological-code", "css-code", "mod-2-homology", "regular-map"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Approved by owner card (relayed by swarm manager #2), verbatim option \"A Approve (Recommended)\" (\"Lands on a green check, with the text shown in the chat.\"). Lean, sorry-free, stage T2 (additive groups and Nat.card, no matrices): QOU/BringsSurface/BringCodeLogicalDimension.lean, merged in #22263; δ₁∘δ₀ = 0 is delta1_comp_delta0, and bring_code_logical_dimension is Nat.card H1 = 2^8 with H1 = ker δ₁ / im δ₀. Bean qou-mqfl (part (b), the HaPPY descent, stays open)." },
  ],
});
