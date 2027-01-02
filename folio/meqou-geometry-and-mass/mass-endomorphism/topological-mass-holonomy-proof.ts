import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:topological-mass-holonomy",
  title: "Proof that the descended term equals the unknot-core holonomy",
  uses: ["lem:topological-mass-holonomy"],
  cites: ["yekutieli2015"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
  citedSteps: [{ cite: "yekutieli2015" }],
});
