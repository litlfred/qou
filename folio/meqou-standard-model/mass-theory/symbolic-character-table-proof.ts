import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table",
  of: "prop:symbolic-character-table",
  renamedFrom: ["prf:symbolic-character-table-sketch", "rem:symbolic-character-table-argument"],
  title: "Proof of the symbolic single-generator character table",
  uses: ["prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: **Lean.** The Lean works over any commutative ring, with $q$ a unit and seminormal data satisfying $a_1 = q$ and $a_\\rho + a_{-\\rho} = q - q^{-1}$ (so $a_{-1} = -q^{-1}$, the value used in Step 1). `QOU.SchurWeyl.SigmaOneTrace.first_le`, `rho_zero_one` and `swap_not_std` are the corner argument of Step 2. `trace_sigmaOne` is the count $\\operatorname{tr}\\sigma_1 = r_\\lambda q - k_\\lambda q^{-1}$, and `trace_sigmaOne_mul` is the factorisation in division-free form, $\\operatorname{tr}\\sigma_1\\cdot(q^2-1) = (r_\\lambda q^2 - k_\\lambda)(q - q^{-1})$. `rowCount_eq_colCount` is the transpose bijection of Step 3, and `trace_sigmaOne_selfConj` gives $\\operatorname{tr}\\sigma_1 = r_\\lambda h$ with $2r_\\lambda = f^\\lambda$. The tabulated values $1,3,8,10$ are `QOU.BraidKnot.ClambdaColumn.clambda_21` to `clambda_4111`, through the hook-length formula. $\\square$" },
    { kind: "status", date: "2026-12-19", body: "Lean bridge added (bean qou-skf0): QOU.SchurWeyl.SYTBridge.rowCount_eq_card_rowClass identifies the SigmaOneTrace tableau count with the ClambdaColumn count, so the tabulated values 1, 3, 8, 10 enter the trace in Lean (trace_sigmaOne_rowClass), not only in prose. Gap found in independent review." },
    { kind: "status", date: "2026-12-18", body: "Full proof of the single-generator statement, Steps 1 to 3, matching the Lean SigmaOneTrace (bean qou-skf0). The [3,1,1] pair argument moved to prf:symbolic-character-table-pairs-sketch." },
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former proposition. The block is now conj:symbolic-character-table (bean qou-d7kc) because no Lean proves the character values, so this text is the argument towards it, not a proof." },
  ],
  cites: ["hoefsmit1974", "sagan2001", "geckpfeiffer2000"],
  citedSteps: [{ cite: "hoefsmit1974" }, { cite: "sagan2001" }],
});
