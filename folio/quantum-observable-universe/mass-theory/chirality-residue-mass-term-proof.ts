import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-residue-mass-term-sketch",
  sketch: true,
  of: "conj:chirality-residue-mass-term",
  renamedFrom: ["prf:chirality-residue-mass-term", "rem:chirality-residue-mass-term-sketch"],
  title: "Chirality / non-chirality split",
  uses: ["conj:chirality-residue-mass-term"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "The block this argues for is `conj:chirality-residue-mass-term`, so the argument is an interpretive sketch, not a proof." },
  ],
});
