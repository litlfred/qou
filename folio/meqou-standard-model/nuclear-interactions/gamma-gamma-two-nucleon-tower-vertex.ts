import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gamma-gamma-two-nucleon-tower-vertex",
  title:
    "Iterated $\\gamma\\gamma$ tower descent, linking-neutral chiral-vertex reduction, and the $H_{12} \\to H_6 \\to H_3$ two-nucleon Ocneanu factorisation",
  lean: {
    ref: "qou:QOU.NuclearInteractions.GammaGammaTwoNucleonTowerVertex.gamma_gamma_two_nucleon_tower_vertex_complete",
    validation: "validated",
  },
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:def:braid-group",
    "def:photon",
    "prop:borromean-two-photon-factorisation",
    "meqou-geometry-and-mass:prop:h3-markov-wenzl-weights",
  ],
  proofs: ["prf:gamma-gamma-two-nucleon-tower-vertex"],
  cites: [
    "jones1985",
    "jones1987",
    "wenzl1988",
  ],
  tags: [
    "pair-production",
    "two-photon",
    "hecke-tower",
    "ocneanu-trace",
    "two-nucleon",
    "chiral-vertex",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:symmetric-crystal-pair-production` from uses: the four identities are proved from the Hecke relation, writhe additivity and Ocneanu conditional expectations; the symmetric-crystal pairing named in item 4 is context, and the proof does not invoke it." },
    {
      kind: "note",
      body: "Establishes the pre-registered multi-strand gamma-gamma tower vertex algebra across H_12 -> H_6 -> H_3 over arbitrary commutative rings [CommRing R]: linking-neutral reduction to chiral vertices V_i, cabled writhe exclusion, +1 staircase telescoping, Hecke V-basis trace, and iterated Ocneanu conditional-expectation factorisation on one- and two-nucleon blocks.",
    },
  ],
});
