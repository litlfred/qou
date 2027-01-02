import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chain-free-end-response",
  title: "The response at the free end of a chain of curves",
  tags: ["chain", "quantum-integer", "bilinear-form", "response"],
  lean: { ref: "qou:QOU.BringsSurface.ChainFreeEnd.chain_response_statement",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:chain-free-end-response"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Work item qou-vwl3. Lean states the linear equations of the chain directly (structure Answers) and never divides; n + 1 in Lean is n on the page. Two values of the form, a + b and ab, cover t = q^2, t = q^-2 and the balanced form at once. That h_n is also the determinant of the form follows from the same recursion by expansion along the last row; this is by hand and not on the page." },
  ],
});
