import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-structure-eigenvalues",
  title: "Proof of Orbital shells from eigenvalues of the photon-electron transfer matrix",
  uses: [
    "prop:shell-structure-eigenvalues",
    "meqou-standard-model:def:transfer-matrix-operator",
    "meqou-standard-model:def:borromean-quark",
    "meqou-standard-model:prop:parity-violation-skein",
  ],
});
