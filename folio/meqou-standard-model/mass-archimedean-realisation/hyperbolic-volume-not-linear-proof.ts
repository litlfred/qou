import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-volume-not-linear",
  title: "Proof that the volume of closures is linear on the Hecke algebra only for at most two strands",
  uses: ["lem:hyperbolic-volume-not-linear", "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume"],
});
