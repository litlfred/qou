import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cpt-d6-d7-d8-closure",
  of: "prop:cpt-d6-d7-d8-closure",
  title: "Proof of the qCPT law",
  uses: ["prop:cpt-d6-d7-d8-closure", "meqou-geometry-and-mass:prop:t-from-trace-cyclicity", "prop:p-from-braid-mirror"],
  cites: ["jones1987", "kassel1995"],
  lean: { ref: "qou:QOU.IwahoriHecke.MarkovTraceSymmetries.normalised_qcpt_law" },
});
