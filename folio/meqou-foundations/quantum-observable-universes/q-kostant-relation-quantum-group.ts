import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-kostant-relation-quantum-group",
  title: "The third relation is the commutator of the quantum group",
  lean: {
    ref: "qou:QOU.Core.QKostantRelation.q_kostant_relation_quantum_group",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-su2",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "prop:q-kostant-square-casimir",
  ],
  proofs: ["prf:q-kostant-relation-quantum-group"],
  tags: ["time", "dirac", "quantum-group", "q-deformation"],
});
