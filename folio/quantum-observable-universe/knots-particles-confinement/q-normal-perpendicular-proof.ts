import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:q-normal-perpendicular",
  title: "Proof that the q-normal is a quarter turn",
  uses: ["prop:q-normal-perpendicular"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
