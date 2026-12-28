import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cl2-pentagon-unit-circle",
  title: "Proof: the five-term relation on the unit circle is the duplication formula",
  uses: ["prop:cl2-pentagon-unit-circle"],
  lean: { ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.cl2_pentagon_every_item" },
});
