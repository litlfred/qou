import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:edge-madelung-identity",
  title: "The Madelung split on one edge, without square roots",
  lean: { ref: "qou:QOU.FluidDynamics.PolynomialQuantumStress.edge_madelung" },
  proofs: ["prf:edge-madelung-identity"],
  uses: ["rem:madelung-fluid"],
  tags: ["madelung", "quantum-pressure", "polynomial-identity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `PolynomialQuantumStress` (`edge_madelung`, `edge_madelung_constant`). The mesh limit is not treated." },
  ],
});
