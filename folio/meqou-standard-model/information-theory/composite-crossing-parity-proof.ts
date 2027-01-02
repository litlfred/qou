import { proof } from "../../schema/builders";

export default proof({
  label: "prf:composite-crossing-parity",
  of: "prop:composite-crossing-parity",
  title: "A square has the parity of its root",
  uses: ["prop:composite-crossing-parity"],
  lean: {
    ref: "qou:QOU.Information.crossing_parity_eq_Z",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Machine-checked in the block's Lean sibling (`crossing_parity_eq_Z`, with the budget identity `crossingBudget`); compiled standalone with Lean v4.35.0." },
  ],
});
