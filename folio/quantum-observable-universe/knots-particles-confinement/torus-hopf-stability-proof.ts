import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-hopf-stability",
  title: "Proof of the crossing-count criterion for stability of torus-knot composites",
  uses: ["prop:torus-hopf-stability", "def:crossing-energy", "def:hadron"],
});
