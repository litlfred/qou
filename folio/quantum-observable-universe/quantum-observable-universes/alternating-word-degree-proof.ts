import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alternating-word-degree",
  title: "Proof that the action of a word in $\\sigma_0$ and $\\sigma_1^{-1}$ counts its crossings",
  uses: [
    "prop:alternating-word-degree",
    "prop:positive-word-degree",
  ],
});
