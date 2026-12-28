import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-burau-cusp-elliptic-monodromy",
  title: "Proof: at $q^2 = -1$ the Hecke fundamental representation of $B_3$ is the elliptic Picard--Lefschetz monodromy",
  uses: ["prop:hecke-burau-cusp-elliptic-monodromy"],
  lean: { ref: "qou:QOU.GaussManin.HeckeBurauCusp.hecke_burau_every_item" },
});
