import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-inflections",
  of: "prop:torus-knot-inflections",
  title: "Proof that a standard torus knot has no other inflections",
  uses: ["prop:torus-knot-inflections"],
  lean: { ref: "qou:QOU.Mass.TorusKnotInflections.torus_knot_inflections" },
});
