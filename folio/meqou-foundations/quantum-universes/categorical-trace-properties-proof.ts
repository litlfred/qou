import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-trace-properties",
  title: "Proof of the trace calculus",
  uses: ["thm:categorical-trace-properties", "def:categorical-trace", "prop:vacuum-monoid", "def:snake-identity"],
});
