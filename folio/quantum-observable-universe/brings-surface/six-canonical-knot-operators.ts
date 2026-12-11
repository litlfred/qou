import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:six-canonical-knot-operators",
  // `six_canonical_knot_operators` (QOU/Core/SixCanonicalKnotOperators.lean)
  // checks the combinatorial content: each word's footprint, computed as the
  // composite of its letters' transpositions, is the table row; the six are
  // distinct bijections and there are six. The flow reading of the statement
  // (letter = transposition of active tubes, word = concatenation) is the
  // stated input, not derived in Lean.
  lean: {
    ref: "qou:QOU.CategoricalReeb.six_canonical_knot_operators",
    validation: "not_checked",
  },
  title:
    "Six canonical knot operators as Reeb-flow trajectories ($S_3$ realisation)",
  tags: [
    "knot-operator",
    "reeb-flow",
    "s3-galois",
    "braid-group",
    "garside-element",
    "color-sectors",
  ],
  uses: [
    "def:q-reeb-flow-on-color-coords",
    "rem:rho-s3-holonomy-exposition",
    "conj:vertex-is-exceptional-divisor",
  ],
  proofs: ["prf:six-canonical-knot-operators"],
  computation: {
    engine: "python",
    script: "computations/reeb_flow_garside_closed_form_verification.py",
    witness: "computations/reeb-flow-garside-closed-form-verification.witness.json",
    status: "verified",
  },
});
