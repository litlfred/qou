import { proof } from "../../schema/builders";

export default proof({
  label: "prf:light-quark-split-needs-em-coupling",
  of: "prop:light-quark-split-needs-em-coupling",
  title: "Proof: Isospin splittings do not fix m_d − m_u without the electromagnetic coupling",
  uses: ["prop:light-quark-split-needs-em-coupling"],
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.light_quark_rank1_shift_and_cal3_circularity" },
});
