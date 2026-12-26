import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:ideal-tetrahedron-law-of-sines",
  title: "Proof of the law of sines for an ideal tetrahedron",
  uses: ["thm:ideal-tetrahedron-law-of-sines"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
