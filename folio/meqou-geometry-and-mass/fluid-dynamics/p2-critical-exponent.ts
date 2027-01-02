import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:critical-exponent",
  renamedFrom: ["conj:critical-exponent"],
  title: "The enstrophy of the $q$-deformed cascade has exponent $4/3$",
  proofs: ["prf:critical-exponent"],
  lean: { ref: "qou:QOU.FluidDynamics.CascadeClosure.cascade_enstrophy" },
  uses: ["conj:q-turbulence-spectrum"],
  tags: ["critical-exponent", "enstrophy", "energy-cascade"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02 10:12Z, option \"Correct all ten, open the PR\". Replaces the conjecture of this name, whose divergence claim is Part A of conj:regularity-breakdown. Old wording: fsh-guts/retired-blocks/fluid-gravity-2027-01-02." },
  ],
});
