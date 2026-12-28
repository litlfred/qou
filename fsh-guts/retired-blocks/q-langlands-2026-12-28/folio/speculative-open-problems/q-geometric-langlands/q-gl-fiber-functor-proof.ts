import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-fiber-functor-sketch",
  renamedFrom: ["rem:q-gl-fiber-functor-sketch"],
  sketch: true,
  of: "conj:q-gl-fiber-functor",
  title: "Sketch: the normalisation determines the equivalence",
  uses: [],
  tags: ["geometric-langlands", "proof-sketch"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Kept as a sketch (bean qou-skf0, 2026-12-28). The missing step is a construction of the normalising object from the automorphic side alone. Steps 2 and 3 are proved in prop:normalised-linear-equivalence." },
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It is a consequence of `conj:q-geometric-langlands` and becomes a proof only with it." },
  ],
});
