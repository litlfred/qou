import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-static-field-on-closed-base",
  title: "A static self-dual field over a closed three-manifold is flat",
  lean: { ref: "qou:Bogomolny.flat_of_bogomolny", validation: "not_checked" },
  proofs: ["prf:no-static-field-on-closed-base"],
  tags: ["bogomolny", "monopole", "self-duality"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean: `flat_of_bogomolny` in MathlibExt/BogomolnyReduction.lean is the algebra of the proof and is weaker than the page: it contains no manifold, and Stokes' theorem, definiteness of the pairing and the Bianchi identity are its hypotheses. The reduction along s, is `selfDual_iff_bogomolny` and `antiSelfDual_iff_bogomolny` in the same file." },
  ],
});
