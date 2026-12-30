import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:meson-qcg-fusion-identity",
  title: "Proof of q-Clebsch–Gordan fusion identity $[3]_q\\cdot[4]_q = [2]_q + [4]_q + [6]_q$",
  uses: ["prop:meson-qcg-fusion-identity"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
