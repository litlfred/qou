import { remark } from "../../schema/builders";

export default remark({
  label: "rem:knot-operator-transition-closures",
  title: "Closures of the nucleon-addition operators: unknot, unknot, Hopf link",
  interprets: "prop:knot-operator-transition",
  uses: ["prop:knot-operator-transition", "rem:knot-particle-dictionary"],
  tags: ["knot-type", "braid-closure", "nucleon-addition", "hopf-link", "unknot", "topology-transition"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-operator-transition by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The Lean Backing.KnotOperatorTransition.knot_operator_nf proves the dominant normal-form terms; the knot types of the closures (an argument by Markov moves, citing the Markov theorem), the progression paragraph and the numerical dominance margins at the aether q are not formalised (no braid-closure or link-isotopy infrastructure in Mathlib) and moved here.",
    },
  ],
});
