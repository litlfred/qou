import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tau-assignment-tower-square",
  title: "Proof of the $\\tau$-assignment tower square",
  of: "prop:tau-assignment-tower-square",
  uses: [
    "prop:tau-assignment-tower-square",
    "thm:jones-markov-trace",
    "prop:coxeter-parabolic-transversal",
  ],
  cites: ["jones1987", "kassel1995"],
  lean: {
    ref: "qou:QOU.Machinery.HeckeGeneral.tauAssignment_tower_natural",
    validation: "not_checked",
  },
});
