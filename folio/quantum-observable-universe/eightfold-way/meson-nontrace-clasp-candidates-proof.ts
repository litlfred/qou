import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-nontrace-clasp-candidates",
  of: "prop:meson-nontrace-clasp-candidates",
  title: "Proof of the non-trace clasp bounds",
  uses: ["prop:meson-nontrace-clasp-candidates"],
  lean: { ref: "qou:QOU.EightfoldWay.NonTraceMesonMassCandidates.dilatation_bounds" },
});
