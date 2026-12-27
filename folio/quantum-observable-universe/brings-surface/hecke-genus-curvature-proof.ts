import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-genus-curvature",
  of: "lem:hecke-genus-curvature",
  title: "Proof of the level-by-level curvature of the Hecke coefficient",
  uses: ["lem:hecke-genus-curvature", "prop:categorical-dq-squared-curvature", "lem:chebyshev-degree-genus"],
});
