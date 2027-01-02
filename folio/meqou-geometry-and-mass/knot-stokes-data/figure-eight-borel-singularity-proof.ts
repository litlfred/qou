import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-borel-singularity",
  renamedFrom: ["meqou-annexes:prf:figure-eight-borel-singularity"],
  title: "Proof that the Borel transform of the $4_1$ state integral has Stokes constant $3$ at $\\mathrm{Vol}(4_1)/\\pi$",
  uses: ["thm:figure-eight-borel-singularity"],
  cites: ["garoufalidis-wheeler-modular"],
  tags: ["figure-eight", "state-integral", "resurgence", "stokes-constant", "laplace-method", "q-series"],
});
