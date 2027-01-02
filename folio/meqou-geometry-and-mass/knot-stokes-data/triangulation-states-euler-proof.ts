import { proof } from "../../schema/builders";

export default proof({
  label: "prf:triangulation-states-euler",
  of: "prop:triangulation-states-euler",
  title: "Proof: The index of a triangulation is the Euler characteristic of its states",
  uses: ["prop:triangulation-states-euler"],
  lean: { ref: "qou:QOU.QBeta.TetrahedronStates.triangulation_states" },
});
