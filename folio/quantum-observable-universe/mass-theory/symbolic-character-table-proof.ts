import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table-sketch",
  sketch: true,
  of: "conj:symbolic-character-table",
  renamedFrom: ["prf:symbolic-character-table", "rem:symbolic-character-table-argument"],
  title: "Argument towards the symbolic single-generator and pair character table",
  uses: ["conj:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former proposition. The block is now conj:symbolic-character-table (bean qou-d7kc) because no Lean proves the character values, so this text is the argument towards it, not a proof." },
  ],
  cites: ["hoefsmit1974", "sagan2001", "geckpfeiffer2000"],
});
