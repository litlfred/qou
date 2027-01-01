import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ladder-recursion-from-q-difference",
  uses: ["meqou-foundations:prop:q-difference-coefficient-recursions"],
  title: "Which recursion a $q$-difference equation gives for the coefficients of its solution",
  lean: { ref: "qou:QOU.QBeta.QDifferenceLadder.ladder_recursions", validation: "leanok" },
  proofs: ["prf:ladder-recursion-from-q-difference"],
  cites: ["garoufalidis-le-2005"],
  tags: ["q-difference", "recursion", "precision-ladder"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block (bean qou-xpmj). It separates what a q-difference equation implies for the coefficients of a solution from what the ladder conjecture assumed." },
  ],
});
