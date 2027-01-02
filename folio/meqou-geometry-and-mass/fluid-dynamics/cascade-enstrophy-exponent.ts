import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cascade-enstrophy-exponent",
  title: "The enstrophy of the $q$-deformed cascade has exponent $4/3$",
  proofs: ["prf:cascade-enstrophy-exponent"],
  lean: { ref: "qou:QOU.FluidDynamics.CascadeClosure.cascade_enstrophy" },
  uses: ["conj:q-turbulence-spectrum"],
  tags: ["critical-exponent", "enstrophy", "energy-cascade"],
});
