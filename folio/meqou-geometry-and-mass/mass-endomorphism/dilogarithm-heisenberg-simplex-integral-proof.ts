import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:dilogarithm-heisenberg-simplex-integral",
  title: "Proof of the Heisenberg simplex integral",
  uses: ["prop:dilogarithm-heisenberg-simplex-integral", "meqou-foundations:prop:crossed-module-inertia-central"],
  cites: ["hain1994", "yekutieli2015"],
  citedSteps: [{ cite: "yekutieli2015" }, { cite: "hain1994" }],
});
