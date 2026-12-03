import { proposition } from "../../schema/builders";

/**
 * Algebraic criterion for one G to match both a magnetic-ratio target and an
 * axial target (issue #10950). Unconditional: targets are variables.
 */
export default proposition({
  label: "prop:magnetic-axial-joint-closure",
  title: "When one spin-isospin element matches the magnetic ratio and the axial coupling",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.both_close_iff" },
  uses: ["def:constituent-magnetic-moment"],
  tags: ["magnetic-moment", "axial-coupling"],
});
