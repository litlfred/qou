import { proof } from "../../schema/builders";

export default proof({
  label: "prf:divided-power-corpus-bridges-and-recurrences",
  of: "thm:divided-power-corpus-bridges-and-recurrences",
  title: "Proof of the divided-power corpus bridges and cleared recurrences",
  uses: [
    "thm:divided-power-corpus-bridges-and-recurrences",
    "thm:divided-power-generating-functions",
    "thm:divided-power-exp-log",
  ],
  cites: ["berthelot1974", "habiro2008"],
});
