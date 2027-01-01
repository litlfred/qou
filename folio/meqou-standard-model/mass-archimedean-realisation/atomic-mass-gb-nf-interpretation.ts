import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:atomic-mass-gb-nf",
  label: "rem:atomic-mass-gb-nf-interpretation",
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_graded_atomic_mass.py",
    witness: ["computations/rho-k-graded-atomic-mass.witness.json"],
    status: "verified",
    requires: ["numpy", "sympy", "mpmath"],
  },
  title: "Three equivalent forms, the density factor $\\rho_K$, and Class-A discipline status",
  tags: [
    "mass",
    "atomic-mass",
    "markov-trace",
    "categorical-density",
    "three-calibration-discipline",
  ],
  uses: [
    "def:atomic-mass-gb-nf",
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
    "rem:rho-k-graded-expansion",
    "prop:alpha-shift-torus-knot",
    "def:binding-scale-catalan",
    "sec:atomic-braid-mass-foundations",
    "prop:per-nucleon-shift-additive-linearity",
    "rem:wedderburn-functional-atomic-reading",
    "rem:proton-residual-constant-fitted",
  ],
  cites: ["kassel1995", "jones1987", "wenzl1988", "codata2022"],
});
