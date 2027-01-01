import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-difference-coefficient-recursions",
  renamedFrom: ["prop:ladder-recursion-from-q-difference"],
  title: "Which recursion a $q$-difference equation gives for the coefficients of its solution",
  lean: { ref: "qou:QOU.QBeta.QDifferenceLadder.ladder_recursions", validation: "leanok" },
  uses: [],
  proofs: ["prf:q-difference-coefficient-recursions"],
  cites: ["garoufalidis-le-2005"],
  tags: ["q-difference", "recursion", "power-series", "ring-first"],
});
