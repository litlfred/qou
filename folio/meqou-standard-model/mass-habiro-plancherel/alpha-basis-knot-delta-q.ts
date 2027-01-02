import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-basis-knot-delta-q",
  title: "q-dimension decoration of the basis knots: $\\delta^{\\mathrm{top}}_q(T_{2,k}) = h\\,[k]_q$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ.alpha_basis_knot_delta_q",
    validation: "trivial",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/delta_q_h_bracket_identity.py",
    witness: [
      "computations/delta-q-h-bracket-identity.witness.json",
    ],
  },
  uses: [
    "def:torus-knot-top-channel-decoration",
  ],
  proofs: ["prf:alpha-basis-knot-delta-q"],
  tags: [
    "alpha-basis-knot",
    "q-dimension",
    "quantum-integer",
    "pre-archimedean",
    "fine-structure-constant",
    "hecke",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `alpha_basis_knot_delta_q` obtains `δ^top_q(T_{2,k}) = q^k − q^{−k}` by unfolding `deltaTop` at `m = 2`; the rest is the standard telescoping identity `h [k]_q = q^k − q^{−k}`. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
  ],
});
