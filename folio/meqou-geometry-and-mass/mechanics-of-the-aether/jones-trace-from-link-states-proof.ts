import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-trace-from-link-states",
  of: "prop:jones-trace-from-link-states",
  title: "Proof: Jones's trace on the Temperley–Lieb tower from link states",
  uses: ["prop:jones-trace-from-link-states"],
  lean: { ref: "qou:QOU.FluidDynamics.AetherTLCell.jones_trace_from_link_states" },
});
