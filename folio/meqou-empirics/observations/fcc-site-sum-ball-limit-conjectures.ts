import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fcc-site-sum-ball-limit-conjectures",
  title: "The FCC site-sum limit and the two models of nuclear charge",
  interprets: "meqou-standard-model:prop:fcc-site-sum-ball-limit",
  uses: [
    "meqou-standard-model:prop:fcc-site-sum-ball-limit",
    "meqou-standard-model:def:uniform-sphere-fcc-charge",
    "meqou-standard-model:def:site-packed-charge",
  ],
  tags: ["coulomb", "nuclear-radius", "fcc", "lattice-sum"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 single-Hamiltonian Wigner-Kirkwood (ETF) nuclear pullback (#22088): exhaustively classifies all 13 macroscopic nuclear terms from one microscopic H_QOU into 6 order-hbar^0 terms (S_4^kin = +0.4324 MeV, Yukawa C_surf = +500.80 MeV fm^5, Gauss-law eta_C), 3 order-hbar^2 terms (Kirzhnits 1/36, Dirac-Slater exchange, Thomas spin-orbit), and 4 honestly quarantined beyond-ETF many-body correlations proved unreachable by smooth ETF via 8 Delta > 0 (bare smooth-ETF 67.98 MeV vs 1.368 MeV). Backed by QOU.Nuclear.SingleHamiltonianWignerKirkwoodNuclearPullbackBridge and 120/100/85-dps dual-engine witness (max_diff 2.20e-85, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
    {
      kind: "note",
      date: "2026-12-19",
      body: "Split from `prop:fcc-site-sum-ball-limit` (Volume III pullback, owner: \"Can you split those conjecure/props at all?\"): the proposition and its proof moved to Volume II (nuclear-interactions); this paragraph, which reads the limit against the two nuclear charge conjectures, stays in Volume III. Text unchanged except the opening clause, which names the proposition it follows from.",
    },
  ],
});
