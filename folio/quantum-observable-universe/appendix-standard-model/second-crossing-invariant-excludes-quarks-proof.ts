import { proof } from "../../schema/builders";

export default proof({
  label: "prf:second-crossing-invariant-excludes-quarks",
  of: "prop:second-crossing-invariant-excludes-quarks",
  title: "Proof that a second crossing invariant cannot give the quark charges",
  uses: ["prop:second-crossing-invariant-excludes-quarks"],
  lean: { ref: "qou:QOU.StandardModel.HyperchargeClassInstances.witness_eq" },
});
