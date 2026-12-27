import { proof } from "../../schema/builders";

export default proof({
  label: "prf:derivation-transport-triad-conservation",
  of: "prop:derivation-transport-triad-conservation",
  title: "Proof: Transport by derivations gives energy-conserving triads, without a trace",
  uses: ["prop:derivation-transport-triad-conservation"],
  lean: { ref: "qou:QOU.FluidDynamics.ModalTriad.transfer_eq_advection_nc" },
});
