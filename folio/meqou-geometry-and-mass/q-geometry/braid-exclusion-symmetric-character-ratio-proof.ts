import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-exclusion-symmetric-character-ratio",
  renamedFrom: ["prf:cp-character-ratio-writhe"],
  of: "prop:braid-exclusion-symmetric-character-ratio",
  title: "Proof that the exclusion-to-symmetric character ratio depends only on length and writhe",
  uses: ["prop:braid-exclusion-symmetric-character-ratio"],
  lean: { ref: "qou:QOU.Observations.CPWritheRatio.cp_character_ratio_writhe_bundle" },
});
