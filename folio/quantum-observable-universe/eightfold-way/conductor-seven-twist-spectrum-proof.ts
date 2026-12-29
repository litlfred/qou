import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conductor-seven-twist-spectrum",
  title: "Proof of the crossing eigenvalues of a conductor-seven braid representation being a scalar times the seventh roots of unity at the quadratic residues, or at the non-residues",
  uses: ["prop:conductor-seven-twist-spectrum", "prop:odd-braid-rep-conductor-seven"],
});
