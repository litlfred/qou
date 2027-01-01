import { proof } from "../../schema/builders";

export default proof({
  label: "prf:state-integral-lattice-finite-rank",
  of: "prop:state-integral-lattice-finite-rank",
  title: "Proof: The lattice of state integrals is spanned by max(A,B) of them",
  uses: ["prop:state-integral-lattice-finite-rank"],
  lean: { ref: "qou:QOU.QBeta.StateIntegral.row_zero_in_window" },
});
