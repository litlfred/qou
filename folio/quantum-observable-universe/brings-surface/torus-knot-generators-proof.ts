import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-generators",
  title: "Proof of the finiteness of the torus-knot generator set",
  of: "prop:torus-knot-generators",
  tags: ["torus-knot", "generator", "genus", "finiteness"],
  uses: ["prop:torus-knot-generators", "def:knot-particle-generation"],
});
