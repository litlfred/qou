import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:knot-operator-transition",
  title: "Nucleon-addition operators: unknot at $A{=}3$, Hopf link at $A{=}4$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.KnotOperatorTransition.knot_operator_nf",
    validation: "not_checked",
  },
  uses: ["def:per-nucleon-channel-decomposition", "rem:knot-particle-dictionary", "def:atomic-braid", "def:hecke-normal-form"],
  proofs: ["prf:knot-operator-transition"],
  tags: ["knot-operator", "hopf-link", "unknot", "nucleon-addition", "topology-transition", "dominant-normal-form"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The old lean.ref did not resolve and the declaration of that name was rfl on a lookup table that disagreed with the statement (trefoil at A >= 3). The statement is narrowed to the dominant normal-form terms, proved for every shift c by Backing.KnotOperatorTransition.knot_operator_nf, now the lean.ref. The knot types, the progression and the numerical margins moved to rem:knot-operator-transition-closures.",
    },
  ],
});
