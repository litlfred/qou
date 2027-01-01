import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-not-holonomy-plus-dilogarithm",
  title: "Proof that the mass is not a core holonomy plus quantum dilogarithms",
  uses: [
    "prop:mass-not-holonomy-plus-dilogarithm",
    "prop:transient-trace-not-dilogarithm",
    "def:mass-identity",
  ],
});
