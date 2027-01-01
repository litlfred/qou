import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:confinement-level-unique",
  title: "Proof of the uniqueness of the confinement level",
  uses: ["prop:confinement-level-unique", "def:confinement-level", "prop:confinement-level-exists"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
