import { remark } from "../../schema/builders";

export default remark({
  label: "rem:archimedean-functor-uniqueness-sketch",
  renamedFrom: ["prf:archimedean-functor-uniqueness"],
  interprets: "conj:archimedean-functor-uniqueness",
  title: "Argument sketch for archimedean realisation uniqueness",
  uses: ["conj:archimedean-functor-uniqueness"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:archimedean-functor-uniqueness` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
