import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-product-neutral-terms",
  title: "Of the twelve words in a two-photon product only the vertex and its square are U(1)-neutral",
  lean: { ref: "qou:QOU.PhotonU1NeutralCut.table" },
  uses: ["def:photon", "prop:photon-vertex-minimal-neutral"],
  tags: ["photon", "u1-neutral", "writhe", "two-photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonU1NeutralCut. Decided by kernel computation in core Lean. Sorry-free." },
  ],
});
