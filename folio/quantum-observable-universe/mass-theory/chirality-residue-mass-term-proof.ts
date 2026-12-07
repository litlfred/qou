import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chirality-residue-mass-term-sketch",
  renamedFrom: ["prf:chirality-residue-mass-term"],
  interprets: "conj:chirality-residue-mass-term",
  title: "Argument sketch for Chirality / non-chirality split",
  uses: ["conj:chirality-residue-mass-term"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "The block this argues for is `conj:chirality-residue-mass-term`, so the argument is an interpretive sketch, not a proof." },
  ],
});
