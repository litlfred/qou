import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pauli-ladder-vacuum-scalar",
  title: "Proof that the Pauli ladder is the lowest exponent",
  uses: ["prop:pauli-ladder-vacuum-scalar"],
  lean: { ref: "qou:QOU.Nuclear.PauliLadderVacuumScalar.pauli_ladder_every_item" },
});
