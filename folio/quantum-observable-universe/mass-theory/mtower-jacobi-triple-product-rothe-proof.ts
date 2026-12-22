import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:mtower-jacobi-triple-product-rothe",
  title: "Proof of the formal Jacobi triple product via bilateral Rothe stabilization",
  uses: ["thm:mtower-jacobi-triple-product-rothe"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
