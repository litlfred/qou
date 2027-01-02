import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-clock",
  title: "Proof that strands bound to a line share one clock",
  uses: ["prop:one-clock", "prop:categorical-time-calculus", "def:categorical-time"],
});
