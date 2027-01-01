import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedron-index-block-product",
  renamedFrom: ["meqou-annexes:prop:tetrahedron-index-block-product"],
  title: "The tetrahedron index is the product of two infinite products",
  lean: { ref: "qou:QOU.QBeta.TetBlockFactorisation.tetrahedron_index_block_product" },
  proofs: ["prf:tetrahedron-index-block-product"],
  uses: ["prop:tetrahedron-index-triality"],
  cites: ["garoufalidis-gu-marino2023peacock", "dimofte-gaiotto-gukov2013", "andrews1976"],
  tags: ["tetrahedron-index", "q-series", "q-pochhammer", "stokes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.TetBlockFactorisation.tetrahedron_index_block_product. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `TetBlockFactorisation.pN_conv`, `hN_conv` (part a), `block_eq_Fc` and `tet_block` (b), `pN_isCoeff`, `hN_isCoeff` (the coefficients of the two finite products; their convolution `blockF` is the definition of b_N). In Lean the sum over n is cut at any M ≥ 2|m|+|j|+2; `block_far` shows that later terms vanish." },
  ],
});
