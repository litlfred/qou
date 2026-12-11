import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:qbeta-c4-from-c3-c8-product-identity",
  tracking: ["qou-eflf"],
  title:
    "$c_4 = c_8 / c_3$ via the structural product identity $c_3 \\cdot c_4 = c_8$",
  tags: [
    "qbeta",
    "c-4",
    "c-k",
    "product-identity",
    "j-hopf",
    "silver-ratio",
    "lean",
  ],
  lean: {
    ref: "qou:QOU.QBeta.c4_eq_c8_div_c3_at_silver",
    validation: "not_checked",
  },
  computation: {
    engine: "sympy",
    script: "computations/qbeta/qbeta_silver_rationals.py",
    witness: "computations/qbeta/qbeta-silver-rationals.witness.json",
    status: "verified",
  },
  uses: ["prop:qbeta-c8-c10-silver-rationals", "conj:qbeta-c-k-closed-forms"],
  tracking: ["qou-eflf"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): the identity c_8 = c_3 c_4 for all b follows only from the closed forms c_4 = c_3 b^4 (conj:qbeta-c-k-closed-forms) and c_8 = c_3^2 b^4, so it is conditional on a conjecture; the Lean checks only the silver-ratio arithmetic. The former proof block keeps its label `prf:qbeta-c4-from-c3-c8-product-identity` and now opens by saying the identity is conditional (the merge with origin/main kept main's block, so the planned label rem:qbeta-c4-from-c3-c8-conditional-derivation was not created). Tracking bean qou-eflf.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-eflf. Its proof assumes the closed forms of conj:qbeta-c-k-closed-forms, under which the identity is a tautology, and the Lean c4_eq_c8_div_c3_at_silver checks only the rational arithmetic at the silver ratio; the coefficients are not defined in Lean. The prf: block is kept as a proof sketch conditional on those closed forms.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean proofs use `norm_num` pure rational arithmetic." },
    {
      kind: "status",
      body: "The sorry-free norm_num Lean theorem c4_eq_c8_div_c3_at_silver checks only the silver-ratio arithmetic, not the identity in b. It: the product identities c_3·c_4=c_8 (c_4=−49/32) and c_3·c_6=c_9 (c_6=7/2) are verified exact at the silver ratio b²=7/8. Shares the silver-rationals verification script.",
    },
  ],
});
