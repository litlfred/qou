import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-parity-split",
  of: "prop:bar-parity-split",
  title: "The even part of any element is fixed and the odd part is negated",
  uses: ["prop:bar-parity-split"],
  lean: {
    ref: "qou:QOU.Foundations.BarParitySplit.parity_split_identity_readout_iff",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Machine-checked in `QOU/Foundations/BarParitySplitIdentityReadout.lean` (Lean v4.35.0, lean-direct)." },
  ],
});
