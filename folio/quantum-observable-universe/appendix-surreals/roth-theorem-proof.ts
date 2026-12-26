import { proof } from "../../schema/builders";

export default proof({
  label: "prf:roth-theorem",
  title: "Proof: Roth's theorem",
  of: "prop:roth-theorem",
  uses: ["prop:roth-theorem"],
});
