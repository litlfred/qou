import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-hopf-stability",
  title: "Proof of Torus knot composites on Bring's surface are stable hadrons",
  uses: ["prop:torus-hopf-stability", "rem:borromean-topological-confinement"],
});
