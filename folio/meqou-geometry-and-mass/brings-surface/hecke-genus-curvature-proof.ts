import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-genus-curvature",
  of: "lem:hecke-genus-curvature",
  title: "Proof of the level-by-level curvature of the Hecke coefficient",
  cites: ["edwards1987-pascal", "mactutor-al-karaji", "mactutor-jia-xian"],
  uses: ["lem:hecke-genus-curvature", "meqou-foundations:prop:categorical-dq-squared-curvature", "lem:chebyshev-degree-genus"],
});
