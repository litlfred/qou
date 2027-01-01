import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exclusion-channel-distinct-level-minimum",
  title: "Proof of prop:exclusion-channel-distinct-level-minimum",
  proves: "prop:exclusion-channel-distinct-level-minimum",
  tags: ["exclusion-channel", "combinatorics", "vacuum-ring", "generating-function"],
  lean: { ref: "qou:QOU.Nuclear.PauliLadderVacuumScalar.pauli_ladder_every_item" },
  uses: ["prop:exclusion-channel-distinct-level-minimum"],
});
