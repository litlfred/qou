import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-exclusion-symmetric-character-ratio",
  title: "Exclusion-to-symmetric one-dimensional Hecke character ratio depends only on word length and writhe",
  lean: {
    ref: "qou:QOU.Observations.CPWritheRatio.cp_character_ratio_writhe_bundle",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:braid-exclusion-symmetric-character-ratio"],
  tags: ["exclusion-channel", "writhe", "one-dimensional-character", "ring-first"],
});
