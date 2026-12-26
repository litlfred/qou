import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qwalk-drift-is-stabilisation-difference",
  of: "prop:qwalk-drift-is-stabilisation-difference",
  title: "Proof of the drift of the q-weighted walk is the difference of the two framed stabilisations of the unknot under any Markov parameter",
  lean: { ref: "qou:QOU.StandardModel.QWalkNeutrinoStabilisation.stab_sum_eq" },
  uses: ["prop:qwalk-drift-is-stabilisation-difference"],
});
