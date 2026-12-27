import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mfw-equality-homogeneous-words",
  of: "prop:mfw-equality-homogeneous-words",
  title: "Proof of for a homogeneous braid word the top z-coefficient of a Markov trace on a Hecke tower is Cromwell's product of column factors",
  lean: { ref: "qou:QOU.StandardModel.MFWBraidedTraceDegree.homogeneous_sharp" },
  uses: ["prop:mfw-equality-homogeneous-words"],
});
