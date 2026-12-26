import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:euclidean-cole-hopf-viscosity",
  title: "With the Euclidean sign, a quantum pressure is a viscosity",
  lean: { ref: "qou:QOU.FluidDynamics.EuclideanColeHopf.burgers_of_euclidean_madelung" },
  proofs: ["prf:euclidean-cole-hopf-viscosity"],
  uses: ["rem:madelung-fluid", "rem:q-navier-stokes-viscosity"],
  cites: ["garbaczewski-kondrat-olkiewicz1997"],
  tags: ["cole-hopf", "burgers", "quantum-pressure", "viscosity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `EuclideanColeHopf` (`burgers_of_euclidean_madelung`, `density_of_shift`), at the level of jets; the chain rule is applied by hand in the definitions. The remark on the real-time sign is elementary and not in Lean." },
  ],
});
