import { proof } from "../../schema/builders";

export default proof({
  label: "prf:incompleteness-implies-horizon",
  title: "Proof of Turing completeness with $\\mathbb{N}$-embedding implies non-empty computational horizon",
  uses: ["prop:incompleteness-implies-horizon"],
});
