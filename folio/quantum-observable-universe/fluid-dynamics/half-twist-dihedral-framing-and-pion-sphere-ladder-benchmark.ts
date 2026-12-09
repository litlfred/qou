import { remark } from "../../schema/builders";

export default remark({
  label: "rem:half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark",
  title:
    "Five-class dihedral half-twist shares, three-scale Fermi kinetic reconciliation, and parameter-free nuclear binding and composite $\\beta^-$ benchmarks",
  interprets: "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
  uses: [
    "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
    "conj:tfcg-half-twist-k2-pion-sphere-unification",
    "conj:star-homogenized-one-cell-kinetic-binding",
    "prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "turaev-viro1992",
    "jones1987",
    "wigner1937",
    "danielewicz-lee2009",
  ],
  tags: [
    "edge-share",
    "skein-theory",
    "pauli-ladder",
    "symmetry-energy",
    "nuclear-binding",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps verified benchmark summary for `thm:half-twist-dihedral-framing-and-pion-sphere-ladder` and `conj:tfcg-half-twist-k2-pion-sphere-unification`, backed by `QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean` (`debt: 0`) and `computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json` (bean `qou-ac2t`).",
    },
  ],
});
