import { remark } from "../../schema/builders";

export default remark({
  label: "rem:half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark",
  title:
    "Five-class dihedral half-twist shares, three-scale Fermi kinetic reconciliation, and parameter-free nuclear binding and composite $\\beta^-$ benchmarks",
  interprets: "meqou-standard-model:thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
  uses: [
    "meqou-standard-model:thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
    "meqou-standard-model:conj:tfcg-half-twist-k2-pion-sphere-unification",
    "meqou-standard-model:conj:star-homogenized-one-cell-kinetic-binding",
    "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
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
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps verified benchmark summary for `thm:half-twist-dihedral-framing-and-pion-sphere-ladder` and `conj:tfcg-half-twist-k2-pion-sphere-unification`, backed by `QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean` (`debt: 0`) and `computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json` (bean `qou-ac2t`).",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/tf_cg_half_twist_k2_ladder_unification_probe.py",
    witness: "computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json",
    status: "experimental",
  },
});
