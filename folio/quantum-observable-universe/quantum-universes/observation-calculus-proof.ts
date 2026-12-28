import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observation-calculus",
  title: "Proof of the calculus of observations",
  uses: ["prop:observation-calculus", "prop:categorical-interaction-calculus"],
});
