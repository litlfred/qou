import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-static-field-on-closed-base",
  title: "A static self-dual field over a closed three-manifold is flat",
  lean: { ref: "qou:Bogomolny.flat_of_bogomolny", validation: "leanok" },
  proofs: ["prf:no-static-field-on-closed-base"],
  tags: ["bogomolny", "monopole", "self-duality"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean: `flat_of_bogomolny` in MathlibExt/BogomolnyReduction.lean. Stokes' theorem on the closed base and definiteness of the pairing are its hypotheses; the first paragraph, the reduction along s, is `selfDual_iff_bogomolny` and `antiSelfDual_iff_bogomolny` in the same file." },
  ],
});
