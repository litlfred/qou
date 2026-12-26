import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperelliptic-z5-classification",
  title: "Proof of the classification of hyperelliptic curves with a $\\mathbb{Z}_5$-symmetry",
  uses: ["thm:hyperelliptic-z5-classification"],
});
