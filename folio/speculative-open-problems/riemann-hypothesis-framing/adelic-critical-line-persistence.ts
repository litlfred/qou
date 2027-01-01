import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:adelic-critical-line-persistence",
  title: "Adelic persistence of critical-line alignment for $L(E, s)$",
  lean: {
    ref: "qou:QOU.Transcendental.BringsSurface.AdelicPersistenceL",
    validation: "stub",
  },
  uses: [
    "conj:classical-riemann-hypothesis",
    "meqou-geometry-and-mass:def:classical-riemann-zeta",
    "meqou-foundations:thm:hasse-weil-bound",
    "meqou-foundations:prop:bring-frobenius-traces",
  ],
  cites: ["weil1948"],
  tags: ["riemann-hypothesis", "l-function", "local-to-global", "brings-surface"],
});
