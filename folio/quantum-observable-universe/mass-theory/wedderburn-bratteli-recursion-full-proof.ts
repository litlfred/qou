import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-bratteli-recursion",
  title: "Proof of the Wedderburn–Bratteli recursion for the Jones–Markov weights",
  uses: ["prop:wedderburn-bratteli-recursion", "thm:jones-markov-trace"],
  cites: ["jones1987", "wenzl1988"],
});
