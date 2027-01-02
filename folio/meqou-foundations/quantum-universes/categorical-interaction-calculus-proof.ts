import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-interaction-calculus",
  title: "Proof of the calculus of interactions",
  uses: ["prop:categorical-interaction-calculus", "prop:categorical-time-calculus"],
});
