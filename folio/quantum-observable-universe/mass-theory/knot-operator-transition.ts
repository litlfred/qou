import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:knot-operator-transition",
  title: "Dominant normal-form terms of the nucleon-addition operators for $A \\le 3$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.KnotOperatorTransition.knot_operator_nf",
    validation: "not_checked",
  },
  uses: ["def:per-nucleon-channel-decomposition", "rem:knot-particle-dictionary", "def:atomic-braid", "def:hecke-normal-form"],
  proofs: ["prf:knot-operator-transition"],
  tags: ["knot-operator", "nucleon-addition", "hecke-normal-form", "dominant-normal-form"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "lean.ref repointed from the unresolved `QOU.BraidsAndKnots.knot_operator_transition` (the live `QOU.BraidKnot.knot_operator_transition` is an `rfl` lookup table that disagrees with the statement) to `QOU.MassTheory.Backing.KnotOperatorTransition.knot_operator_nf`, which proves the five normal-form expansions in H₃(q) for any shift c (dominant coefficient 1, all others in hR), i.e. Steps 1–2 of the proof. Not formalised: Step 3, the knot types of the closures (unknot, Hopf link), which rest on the easy direction of Markov's theorem (markov1936, birman1974); Mathlib has no braid-closure / link-isotopy infrastructure. Module added to `QOU.lean` imports.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round after independent review: the title no longer names the knot types (unknot at A = 3, Hopf link at A = 4), which are in rem:knot-operator-transition-closures and not part of the statement; it now names what the statement and knot_operator_nf prove, the dominant normal-form terms. The tags hopf-link, unknot and topology-transition moved with the claim to the remark.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The old lean.ref did not resolve and the declaration of that name was rfl on a lookup table that disagreed with the statement (trefoil at A >= 3). The statement is narrowed to the dominant normal-form terms, proved for every shift c by Backing.KnotOperatorTransition.knot_operator_nf, now the lean.ref. The knot types, the progression and the numerical margins moved to rem:knot-operator-transition-closures.",
    },
  ],
});
