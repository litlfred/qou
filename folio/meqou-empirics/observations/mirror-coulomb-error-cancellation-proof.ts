import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-coulomb-error-cancellation",
  of: "prop:mirror-coulomb-error-cancellation",
  title: "Proof: An undersized radius can hide a missing force in mirror nuclei",
  uses: ["prop:mirror-coulomb-error-cancellation"],
  lean: { ref: "qou:QOU.EightfoldWay.classical_shape_factor_ordering_and_bozejko_speicher_obstruction" },
});
