import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-reading-values",
  title: "The two numbers for the Markov trace",
  tags: ["photon", "observation", "pairing", "electron", "markov-trace"],
  lean: { ref: "qou:MathlibExt.MarkovTraceReading.electron_values", validation: "not_checked" },
  uses: ["prop:electron-photon-reading", "def:electron-knot", "meqou-foundations:rem:markov-disambiguation"],
  proofs: ["prf:electron-reading-values"],
});
