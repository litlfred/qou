import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-casimir-from-dilatation",
  title: "Proof that the $q$-Laplacian is determined by the dilatation",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneWZ.casimir_dilatation_every_item" },
  uses: ["prop:q-casimir-from-dilatation"],
});
