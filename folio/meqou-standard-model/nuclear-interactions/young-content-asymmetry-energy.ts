import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:young-content-asymmetry-energy",
  title: "The content sum of a two- or four-row Young shape grows with $(N - Z)^2$ and a linear Wigner term",
  lean: { ref: "qou:QOU.Nuclear.TetrahedralAlphaSimplexCoordination.four_mul_quark_fourRow_spinPaired_content_diff_eq" },
  proofs: ["prf:young-content-asymmetry-energy"],
  uses: ["prop:jucys-murphy-four-row-wigner-cusp"],
  cites: ["wigner1937"],
  tags: ["young-diagram", "asymmetry-energy", "wigner-cusp"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free, with denominators cleared over a commutative ring: `four_mul_quark_twoRow_content_diff_eq` (a), `four_mul_quark_fourRow_spinPaired_content_diff_eq` and `four_mul_nucleon_fourRow_spinPaired_content_diff_eq` (b), and `two_mul_youngContentSum_bridge` from the cell sum to the polynomial (`QOU/Nuclear/TetrahedralAlphaSimplexCoordination.lean`)." },
  ],
});
