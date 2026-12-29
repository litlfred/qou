import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kron-apex-fold-stokes",
  of: "prop:kron-apex-fold-stokes",
  title: "Telescoping of kite holonomies and star–mesh elimination",
  uses: [
    "prop:kron-apex-fold-stokes",
    "prop:kron-reduction",
    "prop:kennelly-stellar-exact"
  ],
  lean: {
    "ref": "qou:QOU.QuantumNetworks.kron_apex_fold_stokes_statement"
  },
});
