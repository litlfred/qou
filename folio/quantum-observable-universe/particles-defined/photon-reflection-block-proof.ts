import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-reflection-block",
  of: "prop:photon-reflection-block",
  title: "Proof of the reflection block properties of the photon",
  lean: { ref: "qou:QOU.PhotonAssertions.independent_of_rep" },
  uses: ["prop:photon-reflection-block"],
});
