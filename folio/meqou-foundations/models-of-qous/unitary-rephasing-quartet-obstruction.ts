import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unitary-rephasing-quartet-obstruction",
  renamedFrom: ["prop:mixing-phase-three-generations"],
  title: "Rephasing quartets of unitary matrices and the threshold $n = 3$",
  lean: { ref: "qou:QOU.MixingPhase.mixing_phase_three_generations" },
  uses: [],
  tags: ["algebra", "unitary-matrix", "rephasing", "involution", "commutative-ring"],
});
