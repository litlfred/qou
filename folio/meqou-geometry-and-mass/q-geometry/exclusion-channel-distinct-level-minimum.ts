import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exclusion-channel-distinct-level-minimum",
  renamedFrom: ["prop:pauli-ladder-vacuum-scalar"],
  title: "Distinct-level exclusion-channel lower bound $2\\sum_{j \\in S} j \\ge n(n-1)$ and vacuum-ring exponent",
  lean: {
    ref: "qou:QOU.Nuclear.PauliLadderVacuumScalar.pauli_ladder_every_item"
  },
  uses: ["meqou-foundations:rem:exclusion-forces-convention-d", "meqou-foundations:cor:vacuum-ring"],
  proofs: ["prf:exclusion-channel-distinct-level-minimum"],
  tags: ["exclusion-channel", "combinatorics", "vacuum-ring", "generating-function"],
});
