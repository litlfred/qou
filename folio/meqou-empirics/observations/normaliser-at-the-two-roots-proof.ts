import { proof } from "../../schema/builders";

export default proof({
  label: "prf:normaliser-at-the-two-roots",
  of: "prop:normaliser-at-the-two-roots",
  title: "Proof that the two powers are one normaliser at the two roots",
  uses: ["prop:normaliser-at-the-two-roots"],
});
