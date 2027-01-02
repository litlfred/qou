import { proof } from "../../schema/builders";

export default proof({
  label: "prf:germ-commutator-q-curvature",
  title: "Proof that the germ commutator is the q-curvature",
  lean: { ref: "qou:QOU.LocalQ.germ_commutator_q_curvature" },
  uses: [
    "prop:germ-commutator-q-curvature",
    "rem:two-observer-parallelogram",
    "def:probe-increment",
    "speculative-open-problems:def:q-flat-connection",
  ],
});
