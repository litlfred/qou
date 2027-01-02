import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kenyon-angle-divided-powers",
  of: "prop:kenyon-angle-divided-powers",
  title: "Proof of the divided-power form of the Kenyon angle",
  uses: ["prop:kenyon-angle-divided-powers"],
  lean: { ref: "qou:QOU.MTower.KenyonLambdaDividedPower.cayley_cleared" },
});
