import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-transseries-counting-barrier",
  renamedFrom: ["prf:skein-transseries-grade-and-counting-decision-barrier"],
  of: "prop:skein-transseries-counting-barrier",
  title:
    "Proof of transseries grade separation, logical independence of the Toda transfer in a propositional model, and independence of Kummer specializations",
  uses: [
    "prop:skein-transseries-counting-barrier",
    "prop:jvw-tractable-orders",
  ],
  lean: { ref: "qou:QOU.Information.skein_transseries_grade_and_counting_decision_barrier" },
  cites: [
    "jaeger1990",
    "arora2009",
    "aaronsonwigderson2009",
    "conway1976",
    "mulmuleysohoni2001",
  ],
});
