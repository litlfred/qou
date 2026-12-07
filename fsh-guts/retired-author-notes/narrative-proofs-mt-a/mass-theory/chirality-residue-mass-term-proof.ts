import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chirality-residue-mass-term-sketch",
  renamedFrom: ["prf:chirality-residue-mass-term"],
  interprets: "conj:chirality-residue-mass-term",
  title: "Argument sketch for Chirality / non-chirality split",
  uses: ["conj:chirality-residue-mass-term"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:chirality-residue-mass-term` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
