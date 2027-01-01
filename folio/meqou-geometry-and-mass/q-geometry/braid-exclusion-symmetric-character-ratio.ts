import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-exclusion-symmetric-character-ratio",
  renamedFrom: ["prop:cp-character-ratio-writhe", "conj:cp-violation-spectral-form"],
  title: "The exclusion-to-symmetric character ratio of a braid depends only on its length and writhe",
  lean: {
    ref: "qou:QOU.Observations.CPWritheRatio.cp_character_ratio_writhe_bundle",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:braid-exclusion-symmetric-character-ratio"],
  tags: ["exclusion-channel", "writhe", "one-dimensional-character", "hecke-algebra", "ring-first"],
});
