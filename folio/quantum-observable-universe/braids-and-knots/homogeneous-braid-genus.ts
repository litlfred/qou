import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:homogeneous-braid-genus",
  title: "The genus of closed homogeneous braids",
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.two_mul_seifertGenus_homogeneous",
    validation: "not_checked",
  },
  uses: ["prop:positive-braid-genus", "def:polygonal-link-type", "prop:alexander-theorem"],
  cites: ["cromwell1989"],
  proofs: ["prf:homogeneous-braid-genus"],
  tags: ["genus", "seifert-surface", "conway-polynomial", "homogeneous-braid", "figure-eight-knot"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/GenBraid/HomogeneousGenus.lean (namespace QOU.MathlibExt.PL.GeomBraid), no sorry and no axiom in its import tree. Item 1 is `top_of_homogeneous` (with `exists_hasConway_bands` for products of bands), item 2 is `braidSurface_minimal_of_homogeneous` (with `le_of_homogeneous`), item 3 is the lean.ref `two_mul_seifertGenus_homogeneous`. The Seifert genus is `QOU.MathlibExt.PL.seifertGenus` (BraidKnotOctonion/Topology/PL/Seifert/Surface.lean), the least genus over the Δ-equivalence class, as in prop:positive-braid-genus. Its only Lean consumer is `BringsSurface.HomogeneousThreeBraidGenus`." },
  ],
});
