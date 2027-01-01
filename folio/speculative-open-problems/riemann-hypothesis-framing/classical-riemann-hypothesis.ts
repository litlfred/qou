import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:classical-riemann-hypothesis",
  title: "Classical Riemann hypothesis",
  tracking: ["cj504", "qou-lmr1"],
  lean: {
    ref: "qou:BraidKnotOctonion.ClassicalRiemannHypothesis",
    validation: "stub",
  },
  uses: [
    "meqou-geometry-and-mass:def:classical-riemann-zeta",
  ],
  tags: ["tier:famous", "riemann-hypothesis", "zeta-function", "millennium"],
});
