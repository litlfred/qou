import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strong-cp-texture-frame",
  of: "prop:strong-cp-texture-frame",
  title: "Proof of the nearest-neighbour texture is a frame, not a mechanism: the flux condition, the axial-frame circularity, the one-loop shape of θ̄ and the sign of the singlet framing",
  lean: { ref: "qou:QOU.StandardModel.StrongCPTextureAndRadiativeShape.biunitary_det_pos_iff" },
  uses: ["prop:strong-cp-texture-frame"],
});
