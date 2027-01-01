import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vorticity-as-face-holonomy",
  of: "prop:vorticity-as-face-holonomy",
  title: "Proof: Discrete vorticity is the abelian case of a face holonomy",
  uses: ["prop:vorticity-as-face-holonomy"],
  lean: { ref: "qou:QOU.FluidDynamics.DECYekutieli.vorticity_as_face_holonomy" },
});
