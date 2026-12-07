import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-torus-knot-rows-theorem",
  of: "prop:b1-torus-knot-rows-theorem",
  title: "Proof of the depth correspondence at the torus-knot rows",
  uses: ["prop:b1-torus-knot-rows-theorem", "prop:b1-figure-8-row-theorem"],
});
