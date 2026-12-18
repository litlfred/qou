import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Riemann Hypothesis Framing (Rung 2a)",
  label: "chap:riemann-hypothesis-framing",
  sections: [
    section({
      title: "Local curve zeta functions, Bring's $H^0/H^1$ degree split, and Reeb spectral analogies",
      label: "sec:riemann-hypothesis-framing",
      blocks: [
        "riemann-hypothesis-framing-intro",
        "classical-riemann-hypothesis",
        "adelic-critical-line-persistence",
        "macroscopic-stability-equivalence",
        "rh-reeb-spectral-dictionary",
        "rh-surreal-bound",
      ],
    }),
    section({
      title: "Tate local factors, profinite divided-power towers, and integral Kummer $\\varprojlim^1$",
      label: "sec:rh-profinite-modular-lim1",
      blocks: [
        "rh-profinite-modular-intro",
        "rh-where-analysis-enters",
        "rh-char-p-gamma",
        "rh-tate-local-factors",
        "rh-kummer-padic-lim1",
        "rh-adelic-split",
        "rh-quantum-modular-continuation",
        "rh-cech-patching",
        "rh-sl2-hat-divided-powers",
        "rh-braid-functional-equations",
      ],
    }),
    section({
      title: "Associator periods, fibre-functor polarisation positivity, and spectral linear independence",
      label: "sec:rh-periods-polarisation-duality",
      blocks: [
        "rh-periods-polarisation-intro",
        "rh-associator-gamma-relations",
        "rh-braid-period-conjecture",
        "rh-mertens-convolution-form",
        "rh-fibre-functor-polarisation",
        "rh-period-spectral-duality",
        "rh-spectral-dual-dictionary",
      ],
    }),
  ],
});
