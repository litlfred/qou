import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pn-crossing-trace-average",
  title: "Proof of the trace average for the $\\mathfrak{p}\\mathfrak{n}$ crossing",
  uses: ["lem:pn-crossing-trace-average"],
  lean: { ref: "qou:QOU.Confinement.PnCrossing.pn_crossing_every_item" },
});
