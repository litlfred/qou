import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to proposition, for the level values $z^{n-1}V_i$ that the computation jet_tower_delta_max.py uses. Lean: QOU.Transcendental.MassTheory.Li2qLinearBound.abs_levelBinding_Li2q_le, on QOU.MassTheory.LevelBindingDecay.abs_levelBinding_le (any ordered commutative ring, any linearly bounded function). That the generator values of the tower are these is a reading and is stated as such on the page. Under the other reading, traces after the inclusions of the tower, the difference is constant (QOU.MassTheory.OcneanuCoherentTower.levelBinding_eq) (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict VACUOUS-LEAN. The class has a trivial instance with delta identically 0.",
    },
    { kind: "note", date: "2026-11-20", body: "The closing sentence named $E_2$-collapse of the GB spectral sequence as a proof route. That route is closed: the length-filtered Hochschild sequence of $H_3$ has $d_2, d_4 \\neq 0$ and stabilises at $E_5$ (`computations/probes/gb_spectral_sequence_h3_probe.py`, bean `qou-6qbv`). The Yekutieli route is unaffected." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:jet-tower-uniform-delta-max",
  renamedFrom: ["conj:jet-tower-uniform-delta-max"],
  title: "The binding contribution of a level decays geometrically",
  proofs: ["prf:jet-tower-uniform-delta-max"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Li2qLinearBound.abs_levelBinding_Li2q_le", validation: "not_checked" },
  uses: [
    "ident:mass-endomorphism-tower",
    ],
  computation: {
    engine: "python",
    script: "computations/jet_tower_delta_max.py",
    witness: "computations/jet-tower-delta-max.witness.json",
    status: "verified",
  },
  tags: [
    "tier:S",
    "jet-tower",
    "uniform-bound",
    "convergence",
  ],
});
