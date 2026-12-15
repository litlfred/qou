import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table",
  renamedFrom: ["rem:symbolic-character-table-argument"],
  title: "Proof of the symbolic single-generator and pair character table",
  uses: ["prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Was rem:symbolic-character-table-argument while the result was a conjecture; now the proof of prop:symbolic-character-table, with the Lean in QOU.BraidsAndKnots.SeminormalCharacter, SeminormalCharacterCount and SeminormalCharacterTable (owner card 16:24:35Z 2026-12-15, \"Fully reducing conjectures\")." },
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former proposition. The block is now conj:symbolic-character-table (bean qou-d7kc) because no Lean proves the character values, so this text is the argument towards it, not a proof." },
  ],
  cites: ["hoefsmit1974", "sagan2001", "geckpfeiffer2000"],
});
