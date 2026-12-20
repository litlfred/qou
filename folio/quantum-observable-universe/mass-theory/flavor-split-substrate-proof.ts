import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:flavor-split-aether",
  renamedFrom: ["prf:flavor-split-substrate"],
  title: "Proof of the aether-pure flavor split formula",
  uses: ["prop:flavor-split-aether", "lem:pair-skein-mass-formula"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
