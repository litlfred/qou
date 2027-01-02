import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-bstarstar-comparison",
  title:
    "Joint empirical evaluation of the unified five-channel functional $B^{\\star\\star}(Z, N)$ across mirror doublets, $2{,}542$ nuclides, $1{,}009$ $\\beta^-$ transitions, and $1{,}051$ $\\alpha$-emitters",
  interprets: "meqou-standard-model:thm:bstarstar-exact-difference-laws",
  uses: [
    "meqou-standard-model:thm:bstarstar-exact-difference-laws",
    "meqou-standard-model:thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/unified_bstarstar_joint_probe.py",
    witness: "computations/nuclear/unified-bstarstar-joint.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "wigner1937",
    "strutinsky1967",
    "nolen-schiffer1969",
    "danielewicz-lee2009",
    "gamow1928",
  ],
  tags: [
    "nuclear-binding",
    "ame2020",
    "benchmark",
    "mirror-nuclei",
    "beta-decay",
    "alpha-decay",
    "coulomb-energy",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned (`q0Anchor: proton`), `< 250 ms` (`51.47 ms` core O(1) sweep) zero-fit comparison-boundary evaluation (`0` fitted parameters, `0` `float64`, `0` intra-arm model mixing) backed by `computations/nuclear/unified-bstarstar-joint.witness.json` and `QOU/Nuclear/UnifiedHamiltonianDifferenceLaws.lean` (Wave-4 Strategy 1, bean `qou-w4n1`).",
    },
  ],
});
