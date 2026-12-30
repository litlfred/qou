import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-transport-energy-budget",
  of: "prop:twisted-transport-energy-budget",
  title: "Proof: A twisted transport has a first-order energy defect; the balanced difference has none",
  uses: ["prop:twisted-transport-energy-budget", "meqou-foundations:prop:oq-su2-haar-positive"],
  lean: { ref: "qou:QOU.FluidDynamics.ModalTriad.twisted_transport_energy_budget" },
});
