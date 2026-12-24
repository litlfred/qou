import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-obstruction-calc-sketch",
  sketch: true,
  of: "conj:q-gl-obstruction-calc",
  renamedFrom: ["prf:q-gl-obstruction-calc", "rem:q-gl-obstruction-calc-sketch"],
  title: "Obstruction to $q$-flatness",
  uses: ["conj:q-gl-obstruction-calc"],
  tags: ["geometric-langlands", "proof-sketch"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It relies on the hypothesis (H-HKR), which is not proved." },
  ],
});
