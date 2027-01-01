import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-difference-coefficient-recursions",
  renamedFrom: ["prf:ladder-recursion-from-q-difference"],
  of: "prop:q-difference-coefficient-recursions",
  title: "Proof: which recursion a $q$-difference equation gives for the coefficients of its solution",
  uses: ["prop:q-difference-coefficient-recursions"],
  lean: { ref: "qou:QOU.QBeta.QDifferenceLadder.ladder_recursions" },
});
