import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-action-tensor",
  label: "rem:why-B3",
  title: "$B_3$ in the Descartes universe: rationale",
  tags: ["braid-group", "descartes", "schur-weyl"],
  uses: ["prop:braid-action-tensor", "conj:fibre-polynomial-growth"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Rank two of V, and with it SU(2) emergence, is derived given named choice N46 (conj:fibre-polynomial-growth). Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R6." },
  ],
});
