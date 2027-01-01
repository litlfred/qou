import { example } from "../../schema/builders";

export default example({
  label: "ex:nitrogen-14-threading",
  title:
    "The ${}^{14}\\mathrm{N}$ maximal braid shortcut vs ${}^{14}\\mathrm{C}$ broken alternation",
  tags: [
    "nitrogen-14",
    "carbon-14",
    "braid-word",
    "threading",
    "alternation",
    "pauli-cost",
    "coulomb",
    "beta-decay",
  ],
  uses: ["meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
});
