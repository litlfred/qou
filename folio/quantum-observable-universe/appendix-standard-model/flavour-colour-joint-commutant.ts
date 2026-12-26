import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-colour-joint-commutant",
  title: "The joint commutant of gl2 on the flavour pair and gl3 on the colour pair lies in the span of the four products of identity and crossing",
  lean: { ref: "qou:QOU.StandardModel.GaugeCommutantOperatorTensor.flavour_colour_commutant" },
  uses: ["prop:two-strand-gl2-commutant-highest-weight", "prop:two-strand-gl3-commutant-highest-weight"],
  tags: ["schur-weyl", "commutant", "flavour", "colour"],
  proofs: ["prf:flavour-colour-joint-commutant"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers GaugeCommutantOperatorTensor; the kernel-level step is GaugeCommutantTensor.joint_commutant. Commutative domain. Sorry-free, no measured value." },
  ],
});
