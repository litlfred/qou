import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:schur-weyl-mass-decomposition",
  label: "rem:bw-mass-decomposition-dictionary",
  uses: [
    "def:coulomb-charge",
    "prop:wigner-2-coefficient",
    "prop:gb-residue-spectral-sum",
    "prop:markov-pair-z2",
    "prop:shell-schur-weyl-self-duality",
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
