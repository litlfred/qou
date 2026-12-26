import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polarisation-pair-not-hecke-letters",
  of: "prop:polarisation-pair-not-hecke-letters",
  title: "Proof of unit quaternions act transitively on orthogonal polarisation pairs, but no automorphism of the Hecke block carries the two braid letters to generators of such a pair",
  lean: { ref: "qou:QOU.StandardModel.PolarizationHecke.s_noncomm" },
  uses: ["prop:polarisation-pair-not-hecke-letters"],
});
