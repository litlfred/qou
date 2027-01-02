import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-precision-ladder-equivalence",
  title: "Proof of the finite integral Habiro expansion of Markov-trace numerators",
  uses: ["prop:habiro-precision-ladder-equivalence", "meqou-foundations:thm:jones-markov-trace", "rem:habiro-precision-ladder-equivalence-context"],
  cites: ["jones1987"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"These are the terminations recorded for the proton and the deuteron in the [context remark](#rem:habiro-precision-ladder-equivalence-context).\"" },
  ],
});
