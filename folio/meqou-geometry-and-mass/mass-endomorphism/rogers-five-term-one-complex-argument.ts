import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:rogers-five-term-one-complex-argument",
  title:
    "The five-term relation with one complex argument",
  tags: ["dilogarithm", "rogers", "five-term", "complex", "five-two"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.pentagonSum_eq_pi_sq_div_two",
    validation: "leanok",
  },
  proofs: ["prf:rogers-five-term-one-complex-argument"],
  uses: ["thm:rogers-abel-five-term", "lem:rogers-dilogarithm-reflection"],
  cites: ["abel1826", "rogers1907", "lewin1981"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean: pentagonSum_eq_pi_sq_div_two over rogersDomain, the plane without the two cuts. Bean qou-j0w1." },
  ],
});
