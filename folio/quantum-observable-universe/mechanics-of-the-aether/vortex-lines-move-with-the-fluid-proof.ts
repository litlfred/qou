import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vortex-lines-move-with-the-fluid",
  of: "prop:vortex-lines-move-with-the-fluid",
  title: "Proof that vortex lines move with an ideal fluid",
  uses: ["prop:vortex-lines-move-with-the-fluid"],
  lean: { ref: "qou:QOU.FluidDynamics.FrozenVortex.vortex_lines_move" },
});
