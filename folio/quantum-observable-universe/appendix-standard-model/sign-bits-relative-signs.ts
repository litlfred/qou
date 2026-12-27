import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sign-bits-relative-signs",
  title: "Every open sign is a fixed relative sign times a character of the time and complex bits, and the Witt glue fixes its relative orientations but not the sign of the hypercharge",
  lean: { ref: "qou:QOU.StandardModel.SignBitsRelativeSigns.witt_relative_bits_derived" },
  uses: ["prop:hypercharge-glue-witt-class", "prop:hypercharge-glue-aligns-orientations"],
  tags: ["sign-bits", "hypercharge", "witt-class", "orientation"],
  proofs: ["prf:sign-bits-relative-signs"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers SignBitsRelativeSigns. Integer, ZMod and complex algebra. . Sorry-free, no measured value." },
  ],
});
