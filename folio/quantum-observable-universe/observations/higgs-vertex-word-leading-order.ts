import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-vertex-word-leading-order",
  title: "A vertex with n carrier legs starts at order h^n, with leading term the product of the leg exponents",
  lean: { ref: "qou:QOU.StandardModel.HiggsVertexWordLeadingOrder.three_leg_connected_leading" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["higgs", "hecke-algebra", "vertex", "leading-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers HiggsVertexWordLeadingOrder (bean qou-6pq2). The assignment H = sigma^8, W = sigma^4, Z = sigma^6 is a reading (N12), used in no statement. Sorry-free." },
  ],
});
