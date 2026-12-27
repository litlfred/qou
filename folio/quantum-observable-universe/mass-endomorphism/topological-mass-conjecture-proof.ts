import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-decomposition-mass",
  sketch: true,
  title: "The Conjectural Topological Decomposition of Mass",
  uses: ["conj:topological-decomposition-mass", "prop:transient-trace-not-dilogarithm"],
});
