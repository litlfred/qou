import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-borel-all-singularities",
  renamedFrom: ["meqou-annexes:prf:figure-eight-borel-all-singularities"],
  title: "Proof that the Borel transform of the $4_1$ state integral is a sum of translates of one function",
  uses: ["thm:figure-eight-borel-all-singularities", "thm:figure-eight-borel-singularity"],
  tags: ["figure-eight", "state-integral", "resurgence", "stokes-constant", "laplace-integral", "q-series"],
});
