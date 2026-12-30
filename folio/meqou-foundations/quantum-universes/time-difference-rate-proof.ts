import { proof } from "../../schema/builders";

export default proof({
  label: "prf:time-difference-rate",
  title: "Proof that the rate is a derivation to first order",
  uses: ["prop:time-difference-rate"],
});
