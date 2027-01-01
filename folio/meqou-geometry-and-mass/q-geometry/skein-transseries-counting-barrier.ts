import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-transseries-counting-barrier",
  renamedFrom: ["prop:skein-transseries-grade-and-counting-decision-barrier"],
  title:
    "Transseries grade separation on length-filtered skein systems, logical independence of the Toda transfer in a propositional model, and independence of Kummer specializations",
  lean: {
    ref: "qou:QOU.Information.skein_transseries_grade_and_counting_decision_barrier",
    validation: "leanok",
  },
  proofs: ["prf:skein-transseries-counting-barrier"],
  uses: ["prop:jvw-tractable-orders"],
  cites: [
    "jaeger1990",
    "arora2009",
    "aaronsonwigderson2009",
    "conway1976",
    "mulmuleysohoni2001",
  ],
  tags: [
    "transseries-grade",
    "surreal-birthday",
    "counting-vs-decision",
    "toda-barrier",
    "kummer-obstruction",
    "obstruction-hierarchy",
  ],
});
