import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-structure-eigenvalues",
  title: "Proof of Orbital shells from eigenvalues of the photon-electron transfer matrix",
  uses: [
    "prop:shell-structure-eigenvalues",
    "def:transfer-matrix-operator",
    "conj:borromean-quark",
    "prop:parity-violation-skein",
  ],
});
