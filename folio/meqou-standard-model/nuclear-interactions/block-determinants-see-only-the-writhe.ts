import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-determinants-see-only-the-writhe",
  title: "The determinant of a braid on a Hecke block depends only on its writhe",
  lean: { ref: "qou:QOU.Nuclear.IsospinTwistWrithe.seminormal_det_word_pow" },
  proofs: ["prf:block-determinants-see-only-the-writhe"],
  uses: ["prop:full-twist-two-row-isospin", "prop:vertex-words-carry-no-strand-sign", "prop:content-scaling-correspondence"],
  cites: ["ram1997"],
  tags: ["hecke-algebra", "determinant", "writhe", "isospin"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, photon-vertex words cluster). Lean, sorry-free, in `IsospinTwistWrithe` (n + 1 strands, K a field): `chi_σ_eq` and `chi_word` (a), `seminormal_det_word_pow` (b, for writhe at least 0; negative writhe follows from `chi_word` and is on paper only), `perLetter_twoRow` (c, as rational arithmetic from the relation between content sum and T), `chain_coeff_bounds` and `fullTwist_coeff` (the reading), `seminormal_det_gammaGamma_pow` (a vertex word has determinant power 1)." },
  ],
});
