import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-basis-knot-delta-q",
  title: "q-dimension decoration of the basis knots: $\\delta^{\\mathrm{top}}_q(T_{2,k}) = h\\,[k]_q$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ.alpha_basis_knot_delta_q",
    validation: "not_checked",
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
    "prop:alpha-em-categorical-trace-ratio",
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
});
