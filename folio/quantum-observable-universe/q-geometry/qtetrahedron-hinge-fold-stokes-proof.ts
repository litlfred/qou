import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qtetrahedron-hinge-fold-stokes",
  of: "prop:qtetrahedron-hinge-fold-stokes",
  title: "Cancellation of adjacent inverses, the parallel-wing identity, and the Frobenius parallelogram law",
  uses: [
    "prop:qtetrahedron-hinge-fold-stokes"
  ],
  lean: {
    "ref": "qou:QOU.QuantumNetworks.qtetrahedron_hinge_fold_stokes_statement"
  },
});
