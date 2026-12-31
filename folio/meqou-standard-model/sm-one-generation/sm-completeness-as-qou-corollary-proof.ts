import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sm-completeness-from-generic-qou",
  title: "Proof of Standard Model completeness by specialization",
  uses: [
    "cor:sm-completeness-from-generic-qou",
    "prop:sm-constituents-complete",
    "meqou-foundations:thm:generic-qou-completeness",
    "meqou-foundations:rem:generic-qou-unwanted-terms-ledger",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Direct specialization of thm:generic-qou-completeness and rem:generic-qou-unwanted-terms-ledger at (D = 4, r_V = 3, r_W = 2, N_g = 3, N_H = 1).",
    },
  ],
});
