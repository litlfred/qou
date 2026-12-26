import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-vev-fixed-point-contraction",
  of: "prop:ew-vev-fixed-point-contraction",
  title: "Proof that the electroweak vev fixed point is a contraction",
  uses: ["prop:ew-vev-fixed-point-contraction"],
  lean: { ref: "qou:QOU.StandardModel.VevResolventContraction.F_lipschitz" },
});
