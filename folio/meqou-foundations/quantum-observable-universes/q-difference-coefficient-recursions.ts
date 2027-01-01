import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-difference-coefficient-recursions",
  title: "Coefficient recursions of formal $q$-difference equations over a commutative ring",
  lean: {
    ref: "qou:QOU.QBeta.QDifferenceLadder.ladder_recursions",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:q-difference-coefficient-recursions"],
  cites: ["garoufalidis-le-2005"],
  tags: ["q-difference", "recursion", "power-series", "ring-first"],
});
