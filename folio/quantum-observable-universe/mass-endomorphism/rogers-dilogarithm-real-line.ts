import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rogers-dilogarithm-real-line",
  title:
    "The Rogers dilogarithm on the real line is a real part",
  tags: ["dilogarithm", "rogers", "real-line", "five-two"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoExtendIdentification.extend_eq_re_cRogersL",
    validation: "leanok",
  },
  proofs: ["prf:rogers-dilogarithm-real-line"],
  uses: ["lem:rogers-dilogarithm-reflection"],
  cites: ["rogers1907", "lewin1981"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean: extend_eq_re_cRogersL, with the extension of FiveTwoRogersExtend at c = pi^2/6. The three regimes are extend_eq_re_cRogersL_of_neg, _of_mem and _of_one_lt. Bean qou-j0w1." },
  ],
});
