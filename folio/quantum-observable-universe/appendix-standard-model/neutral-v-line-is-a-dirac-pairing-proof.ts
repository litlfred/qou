import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutral-v-line-is-a-dirac-pairing",
  of: "prop:neutral-v-line-is-a-dirac-pairing",
  title: "Proof of a neutral weak line is the same as a Dirac pairing of the vacuum with a lepton, integrality on colour singlets does not give it, and no doublet-equivariant datum fixes it",
  lean: { ref: "qou:QOU.StandardModel.NeutralVLineCoev.commutant_scalar" },
  uses: ["prop:neutral-v-line-is-a-dirac-pairing"],
});
