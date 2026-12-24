import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:fivetwo-stokes-unimodular",
  title: "Proof that the leading $5_2$ Stokes matrices are unimodular and mutually inverse under transposition",
  uses: ["prop:fivetwo-stokes-unimodular", "prop:fivetwo-dt-spectrum-split"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "stokes-matrix", "unimodular", "determinant"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
