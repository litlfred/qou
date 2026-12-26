import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mu-tau-plaquettes-opposite",
  of: "prop:mu-tau-plaquettes-opposite",
  title: "Proof of if two columns of a three-by-three complex matrix are orthogonal, swapping the mu and tau rows flips the sign of the Jarlskog plaquette",
  lean: { ref: "qou:QOU.StandardModel.F10OctantLeptogenesisSymmetryBridge.pmns_mu_tau_exchange_flips_octant_and_jarlskog" },
  uses: ["prop:mu-tau-plaquettes-opposite"],
});
