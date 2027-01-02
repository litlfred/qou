import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kron-apex-fold-stokes",
  of: "prop:kron-apex-fold-stokes",
  title: "Telescoping of kite holonomies and star–mesh elimination",
  uses: [
    "prop:kron-apex-fold-stokes",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kennelly-stellar-exact"
  ],
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
});
