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
    { kind: "status", date: "2026-12-28", body: "Kept as a sketch (bean qou-skf0, 2026-12-28). The missing step is the limit of the family of equivalences at q = 1; the family itself is conj:q-geometric-langlands, and for a group other than a torus its spectral side first needs a q-version of nilpotent singular support." },
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It is a consequence of `conj:q-geometric-langlands` and becomes a proof only with it." },
  ],
});
