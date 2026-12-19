import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table",
  of: "prop:symbolic-character-table",
  renamedFrom: ["prf:symbolic-character-table-sketch", "rem:symbolic-character-table-argument"],
  title: "Proof of the symbolic single-generator character table",
  uses: ["prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Lean bridge added (bean qou-skf0): QOU.SchurWeyl.SYTBridge.rowCount_eq_card_rowClass identifies the SigmaOneTrace tableau count with the ClambdaColumn count, so the tabulated values 1, 3, 8, 10 enter the trace in Lean (trace_sigmaOne_rowClass), not only in prose. Gap found in independent review." },
    { kind: "status", date: "2026-12-18", body: "Full proof of the single-generator statement, Steps 1 to 3, matching the Lean SigmaOneTrace (bean qou-skf0). The [3,1,1] pair argument moved to prf:symbolic-character-table-pairs-sketch." },
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former proposition. The block is now conj:symbolic-character-table (bean qou-d7kc) because no Lean proves the character values, so this text is the argument towards it, not a proof." },
  ],
  cites: ["hoefsmit1974", "sagan2001", "geckpfeiffer2000"],
});
