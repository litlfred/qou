import { remark } from "../../schema/builders";

/**
 * Photon color content and degree-2 binding.
 */
export default remark({
  label: "rem:color-pairing-binding",
  renamedFrom: ["meqou-standard-model:rem:color-pairing-binding"],
  title: "Pairs of colours as binding energy",
  interprets: "meqou-standard-model:thm:wedderburn-mass-formula",
  uses: ["meqou-standard-model:def:degree-two-baryon-weight"],
});
