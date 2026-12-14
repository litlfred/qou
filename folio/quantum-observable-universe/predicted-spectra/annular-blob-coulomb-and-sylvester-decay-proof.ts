import { proof } from "../../schema/builders";

export default proof({
  label: "prf:annular-blob-coulomb-and-sylvester-decay",
  of: "conj:annular-blob-coulomb-and-sylvester-decay",
  title:
    "Commutative-ring derivation of the discrete Poisson, annular blob, and Sylvester determinant identities",
  uses: ["conj:annular-blob-coulomb-and-sylvester-decay"],
  lean: {
    ref: "qou:QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay.sylvester_boundary_decay_factorization",
    validation: "validated",
  },
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/annular_blob_coulomb_and_sylvester_qvalue_probe.py",
    witness:
      "computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json",
    status: "verified",
  },
});
