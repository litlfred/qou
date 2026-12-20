import { proof } from "../../schema/builders";

export default proof({
  label: "prf:archimedean-functor-uniqueness-sketch",
  sketch: true,
  of: "conj:archimedean-functor-uniqueness",
  renamedFrom: ["prf:archimedean-functor-uniqueness", "rem:archimedean-functor-uniqueness-sketch"],
  title: "Archimedean realisation uniqueness",
  uses: ["conj:archimedean-functor-uniqueness"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:archimedean-functor-uniqueness` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
