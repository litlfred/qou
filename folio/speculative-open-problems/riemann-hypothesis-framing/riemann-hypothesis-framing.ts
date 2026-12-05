import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Riemann Hypothesis Framing",
  label: "chap:riemann-hypothesis-framing",
  sections: [
    section({
      title: "Local curve zeta functions versus global $L$-functions and $\\zeta(s)$",
      label: "sec:riemann-hypothesis-framing",
      blocks: [
        "riemann-hypothesis-framing-intro",
        "classical-riemann-hypothesis",
        "adelic-critical-line-persistence",
        "macroscopic-stability-equivalence",
        "rh-reeb-spectral-dictionary",
        "rh-surreal-bound",
        "rh-where-analysis-enters",
        "rh-quantum-modular-continuation",
        "rh-mertens-convolution-form",
        "rh-cech-patching",
        "rh-associator-gamma-relations",
        "rh-quantum-modular-continuation",
        "rh-mertens-convolution-form",
        "rh-cech-patching",
        "rh-braid-period-conjecture",
        "rh-braid-functional-equations",
        "rh-where-analysis-enters",
        "rh-kummer-padic-lim1",
        "rh-tate-local-factors",
      ],
    }),
  ],
});
