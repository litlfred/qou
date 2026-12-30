import { proof } from "../../schema/builders";

export default proof({
  label: "prf:edge-madelung-identity",
  of: "prop:edge-madelung-identity",
  title: "Proof: The Madelung split on one edge, without square roots",
  uses: ["prop:edge-madelung-identity"],
  lean: { ref: "qou:QOU.FluidDynamics.PolynomialQuantumStress.edge_madelung" },
});
