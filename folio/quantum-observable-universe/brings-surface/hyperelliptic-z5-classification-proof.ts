import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperelliptic-z5-classification",
  title: "Proof of Minimal-genus hyperelliptic curves with faithful $\\mathbb{Z}_5$-symmetry",
  cites: ["bolza1887"],
  uses: ["thm:hyperelliptic-z5-classification"],
});
