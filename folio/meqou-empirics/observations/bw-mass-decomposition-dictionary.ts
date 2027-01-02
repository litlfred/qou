import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition",
  label: "rem:bw-mass-decomposition-dictionary",
  uses: [
    "meqou-foundations:def:writhe-character",
    "meqou-standard-model:prop:wigner-2-coefficient",
    "meqou-geometry-and-mass:prop:gb-residue-spectral-sum",
    "meqou-standard-model:prop:markov-pair-z2",
    "meqou-standard-model:prop:shell-schur-weyl-self-duality",
  ],
  title:
    "Empirical Bethe–Weizsäcker terms as Schur–Weyl strata",
  tags: [
    "bethe-weizsacker",
    "schur-weyl",
    "mass-formula",
    "dictionary",
    "nuclear-physics",
    "interpretation",
  ],
});
