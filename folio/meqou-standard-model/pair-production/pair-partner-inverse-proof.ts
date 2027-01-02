import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-partner-inverse",
  title: "Proof that the partner is the inverse",
  uses: ["prop:pair-partner-inverse", "prop:pair-carries-product"],
});
