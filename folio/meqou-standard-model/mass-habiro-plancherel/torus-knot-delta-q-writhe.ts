import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-delta-q-writhe",
  title:
    "Writhe exponent of the torus-knot $\\delta_q$ decoration: $\\delta^{\\mathrm{top}}_q(T_{m,p}) = h\\,[(m-1)p]_q$",
  lean: {
    ref: "qou:QOU.TorusKnotDeltaQ.torus_deltaQ_eq_h_qbracket",
    validation: "trivial",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/rosso_jones_three_strand_delta_q.py",
    witness: [
      "computations/rosso-jones-three-strand-delta-q.witness.json",
    ],
  },
  uses: [
    "def:torus-knot-top-channel-decoration",
    "prop:alpha-basis-knot-delta-q",
  ],
  proofs: ["prf:torus-knot-delta-q-writhe"],
  tags: [
    "alpha-basis-knot",
    "q-dimension",
    "quantum-integer",
    "torus-knot",
    "rosso-jones",
    "writhe",
    "pre-archimedean",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `torus_deltaQ_eq_h_qbracket` is the ring identity $q^w - q^{-w} = h[w]_q$ (`geom_sum₂_mul`) evaluated at $w = (m-1)p$; it holds at every exponent, and the torus knot enters only through that exponent. The statement now states the factorisation, with torus knots as the motivating case. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see [the box-braid irreducibility proof](#meqou-foundations:prop:positive-full-twist-braid-minimality)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the level-pair invariant of `QOU/StandardModel/WritheLevelParity.lean` —" },
  ],
});
