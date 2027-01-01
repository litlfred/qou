import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isospin-loop-on-the-nucleon-sectors",
  of: "prop:isospin-loop-on-the-nucleon-sectors",
  title: "Proof: The isospin loop acts by [2]² and 1 on the nucleon sectors",
  uses: ["prop:isospin-loop-on-the-nucleon-sectors"],
  lean: { ref: "qou:QOU.QBeta.WeakCurrentInsertedTrace.J_w" },
});
