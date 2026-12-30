import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-hopf-stability",
  title: "Proof of the crossing-count criterion for stability of torus-knot composites",
  lean: { ref: "qou:QOU.Archimedean.torus_hopf_every_item" },
  uses: ["prop:torus-hopf-stability", "def:crossing-energy", "def:hadron"],
});
