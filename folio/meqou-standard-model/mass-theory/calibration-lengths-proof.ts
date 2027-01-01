import { proof } from "../../schema/builders";

export default proof({
  label: "prf:calibration-lengths",
  title: "Proof of the three calibration lengths",
  uses: ["prop:calibration-lengths"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"subject to the stated relations, checked in Lean over an arbitrary commutative ring with no division ([`calibration_lengths_statement`](#prop:calibration-lengths));\"" },
  ],
});
