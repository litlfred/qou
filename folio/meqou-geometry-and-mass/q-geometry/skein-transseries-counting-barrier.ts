import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-transseries-counting-barrier",
  title: "Transseries grade separation on length-filtered skein systems and independence of Kummer specialisations",
  lean: {
    ref: "qou:QOU.Information.skein_transseries_grade_and_counting_decision_barrier",
    validation: "leanok",
  },
  uses: ["prop:jvw-tractable-orders"],
  proofs: ["prf:skein-transseries-counting-barrier"],
  cites: ["jaeger1990", "arora2009", "aaronsonwigderson2009", "conway1976", "mulmuleysohoni2001"],
  tags: ["transseries-grade", "surreal-birthday", "counting-vs-decision", "kummer-obstruction"],
});
