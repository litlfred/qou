import { proof } from "../../schema/builders";

export default proof({
  label: "prf:archimedean-functor-uniqueness",
  sketch: false,
  of: "prop:archimedean-functor-uniqueness",
  renamedFrom: ["prf:archimedean-functor-uniqueness-sketch", "rem:archimedean-functor-uniqueness-sketch"],
  lean: { ref: "qou:QOU.Archimedean.archimedean_functor_uniqueness_complex" },
  title: "Archimedean realisation uniqueness",
  uses: ["prop:archimedean-functor-uniqueness"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Full proof of the conditional proposition (owner's card 2026-12-25 18:05Z); five-term element corrected to Suslin's orientation." },
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:archimedean-functor-uniqueness` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
