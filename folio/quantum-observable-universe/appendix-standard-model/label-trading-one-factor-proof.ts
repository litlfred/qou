import { proof } from "../../schema/builders";

export default proof({
  label: "prf:label-trading-one-factor",
  title: "Proof that a crossing that trades labels leaves one factor",
  uses: ["prop:label-trading-one-factor"],
});
