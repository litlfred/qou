import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-completeness",
  title: "Proof of Generation completeness: all embeddable knots are reachable",
  cites: ["lickorish1997"],
  uses: ["thm:generation-completeness", "prop:torus-knot-generators", "thm:embeddability-closure"],
});
