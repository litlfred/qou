import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:composite-beta-fns-and-3d-benchmark-qbeta",
  title:
    "Uniform-sphere $\\Lambda_{\\mathrm{FCC}}$ finite-nuclear-size $1\\mathrm{u}$ shape-factor dressing and three-dimensional Wigner--Sylvester / radial-star composite $Q_{\\beta^-}$ coupling",
  lean: {
    ref: "qou:QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.CompositeBetaShapeAndBenchmarkClass",
  },
  uses: [
    "thm:composite-beta-shape-and-benchmark-upgrade",
    "prop:fcc-gamow-teller-selection",
    "prop:borromean-diquark-quadrupole-split",
    "conj:star-homogenized-one-cell-kinetic-binding",
  ],
  cites: [
    "behrens-buhring1971",
    "behrens-buhring1982",
    "sirlin1967",
    "wigner1937",
  ],
  tags: [
    "beta-decay",
    "half-life",
    "shape-factor",
    "finite-nuclear-size",
    "wigner-su4",
    "radial-star",
    "q-value",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`CompositeBetaShapeAndBenchmarkClass` in `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean`, `0` global instances, bean `qou-ac8h`) coupling (a) uniform-sphere $\\Lambda_{\\mathrm{FCC}}$ finite-nuclear-size radial Dirac overlaps (`+5/56 (\\alpha Z)^2` on $\\lambda_2$, volume-convolved $1 + 61/630 (\\alpha Z)^2$ and $1 + 207/3080 (\\alpha Z)^2$) plus Sirlin outer QED and short-distance electroweak inner box dressing ($\\Delta_{\\mathrm{in}}^{\\mathrm{EW}}(q_0) = 0.0211216$) for composite $\\beta^-$ half-lives, and (b) three-dimensional $\\Lambda_{\\mathrm{FCC}}$ radial-star and Sylvester rank-2 Fermi-hop + Wigner $\\mathrm{SU}(4)$ $6 = (1, 0, 0)$ deuteron-pair conservation + Borromean $Q_{\\beta^-}(n)$ for composite $Q_{\\beta^-}$ across the six Table-3.4a benchmarks (witness `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json`). Zero fitted parameters.",
    },
  ],
});
