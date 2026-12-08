import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-torus-knot-rows-theorem",
  of: "conj:b1-torus-knot-rows-theorem",
  title: "Argument for the depth correspondence at the torus-knot rows",
  uses: ["conj:b1-torus-knot-rows-theorem", "conj:b1-figure-8-row-theorem"],
});
