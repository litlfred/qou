import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-bundle-label-trading-one-factor",
  renamedFrom: ["prf:label-trading-one-factor"],
  of: "prop:split-bundle-label-trading-one-factor",
  title: "Proof: label-trading braid crossing forces a common eigenvalue pair",
  uses: ["prop:split-bundle-label-trading-one-factor"],
});
