import { remark } from "../../schema/builders";

export default remark({
  label: "rem:volume-form-degree-scope",
  title: "What the degree bound explains and what it assumes",
  lean: { ref: "qou:QOU.BraidsAndKnots.DegreeThreeReason.pair_eq_antistrand_iff" },
  interprets: "meqou-foundations:prop:volume-form-noetherian-degree-bound",
  uses: ["meqou-foundations:prop:volume-form-noetherian-degree-bound", "def:flavoured-quantum-observable-universe", "meqou-foundations:def:fundamental-object", "meqou-foundations:prop:fundamental-strand-degree"],
  cites: ["gurevich-saponov2012-braided-algebras"],
  tags: ["eightfold-way", "volume-form", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: question 13:39Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9zo8nCuSmv9YRBGzz3cYTC), verbatim \"Like we would need a fourth relation for higher?\"; card tap 14:39Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMSyKybrxKR3CPmxM9Rxrqy4), option \"Yes, and draft the axiom change\". No axiom is changed here. Audit docs/audits/2026-12-29-why-strands-stop-at-degree-three.md." },
  ],
});
