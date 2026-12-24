import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-classical-limit-sketch",
  renamedFrom: ["rem:q-gl-classical-limit-sketch"],
  sketch: true,
  of: "conj:q-gl-classical-limit",
  title: "Classical recovery",
  uses: [],
  tags: ["geometric-langlands", "proof-sketch"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It is a consequence of `conj:q-geometric-langlands` and becomes a proof only with it." },
  ],
});
