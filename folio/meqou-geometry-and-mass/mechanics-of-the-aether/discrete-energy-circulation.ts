import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:discrete-energy-circulation",
  title: "Energy and circulation on a finite $2$-complex",
  lean: {
    ref: "qou:QOU.FluidDynamics.DEC.Complex2.discrete_energy_circulation_complete",
    validation: "leanok",
  },
  proofs: ["prf:discrete-energy-circulation"],
  tags: ["navier-stokes", "energy", "circulation", "discrete-exterior-calculus"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-22",
      body:
        "Beans qou-lke8, qou-9lxj, qou-dvfy. The last sentence of part 2 (ordered ring, " +
        "nu >= 0) is `QOU.FluidDynamics.DEC.Complex2.energy_nonincreasing`.",
    },
  ],
});
