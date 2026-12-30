import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cp-character-ratio-writhe",
  title: "Proof that the alternating-to-symmetric character ratio depends only on length and writhe",
  lean: { ref: "qou:QOU.Observations.CPWritheRatio.writhe_ratio_every_item" },
  uses: ["prop:cp-character-ratio-writhe"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: In the Lean, words are lists of signed letters, and the two characters are the maps `chiAlt` and `chiSym` on the Iwahori–Hecke algebra of a symmetric Coxeter matrix." },
  ],
});
