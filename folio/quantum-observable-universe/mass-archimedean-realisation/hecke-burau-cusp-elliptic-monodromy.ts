import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-burau-cusp-elliptic-monodromy",
  lean: {
    ref: "qou:QOU.GaussManin.HeckeBurauCusp.b0_at_cusp",
    validation: "validated",
  },
  title: "At $q^2 = -1$ the Hecke fundamental representation of $B_3$ is the elliptic Picard--Lefschetz monodromy",
  uses: ["conj:hecke-monodromy-step-two"],
  proofs: ["prf:hecke-burau-cusp-elliptic-monodromy"],
});
