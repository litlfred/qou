import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transient-trace-not-dilogarithm",
  title: "Proof that the transient trace is not a quantum dilogarithm",
  uses: [
    "prop:transient-trace-not-dilogarithm",
    "prop:topological-mass-jet-level",
  ],
});
