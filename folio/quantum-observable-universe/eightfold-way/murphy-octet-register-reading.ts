import { remark } from "../../schema/builders";

export default remark({
  label: "rem:murphy-octet-register-reading",
  title: "The Λ–Σ⁰ order, measured from N toward Ξ, does not depend on the mass sign or on the sign of δ",
  lean: {
    ref: "qou:QOU.EightfoldWay.MurphyOctetRegisterReading.lambda_toward_xi_iff",
  },
  uses: ["prop:murphy-octet-q-deformed-gmo"],
  tags: ["eightfold-way", "baryon", "lambda-sigma", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers MurphyOctetRegisterReading. Inputs flagged: the time orientation χ is a premise; the strange offset δ is a premise, here only δ ≠ 0 is assumed; the overall mass-readout sign N24 is a named choice, and the statement is invariant under it. Sorry-free; CommRing with LinearOrder and IsStrictOrderedRing." },
  ],
});
