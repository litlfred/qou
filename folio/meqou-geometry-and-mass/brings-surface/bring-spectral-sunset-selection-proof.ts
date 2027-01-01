import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-spectral-sunset-selection",
  title: "Proof of the selection rule for the typed spectral sunset",
  uses: ["prop:bring-spectral-sunset-selection", "prop:bring-reflection-parity"],
  cites: ["serre1977"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: the character formula is cited, not proved here, and the Lean statement takes it as an assumption on the typed datum. Superseded: the character formula is now proved, in the text and in Lean (`MathlibExt.InvariantsFromCharacter`)." },
  ],
  citedSteps: [{ cite: "serre1977" }],
});
