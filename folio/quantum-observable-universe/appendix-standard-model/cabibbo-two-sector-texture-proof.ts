import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cabibbo-two-sector-texture",
  of: "prop:cabibbo-two-sector-texture",
  title: "Proof of in the two-sector CKM texture the Cabibbo angle depends on the steps only through a squared sum, splitting lowers it, and equal steps force equal moduli",
  lean: { ref: "qou:QOU.StandardModel.CabibboTwoSectorTexture.mixing_two_generation" },
  uses: ["prop:cabibbo-two-sector-texture"],
});
