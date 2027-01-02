import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:straight-vortex-pair",
  title: "A straight anti-parallel vortex pair does not collide",
  proofs: ["prf:straight-vortex-pair"],
  lean: { ref: "qou:QOU.FluidDynamics.StraightVortexPair.straight_vortex_pair" },
  uses: [],
  tags: ["vorticity", "biot-savart", "anti-parallel"],
});
