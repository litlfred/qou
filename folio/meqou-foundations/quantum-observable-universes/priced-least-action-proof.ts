import { proof } from "../../schema/builders";

export default proof({
  label: "prf:priced-least-action",
  title: "Proof that a price for each crossing puts crossings first",
  uses: [
    "prop:priced-least-action",
  ],
});
