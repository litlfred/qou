import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:knot-operator-transition",
  title: "Nucleon-addition operators: unknot at $A{=}3$, Hopf link at $A{=}4$",
  lean: { ref: "qou:QOU.MassTheory.Backing.KnotOperatorTransition.knot_operator_nf", validation: "not_checked" },
  uses: ["def:per-nucleon-channel-decomposition", "rem:knot-particle-dictionary", "def:atomic-braid", "def:hecke-normal-form"],
  proofs: ["prf:knot-operator-transition"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "lean.ref repointed from the unresolved `QOU.BraidsAndKnots.knot_operator_transition` (the live `QOU.BraidKnot.knot_operator_transition` is an `rfl` lookup table that disagrees with the statement) to `QOU.MassTheory.Backing.KnotOperatorTransition.knot_operator_nf`, which proves the five normal-form expansions in H₃(q) for any shift c (dominant coefficient 1, all others in hR), i.e. Steps 1–2 of the proof. Not formalised: Step 3, the knot types of the closures (unknot, Hopf link), which rest on the easy direction of Markov's theorem (markov1936, birman1974); Mathlib has no braid-closure / link-isotopy infrastructure. Module added to `QOU.lean` imports.",
    },
  ],
  tags: ["knot-operator", "hopf-link", "unknot", "nucleon-addition", "topology-transition", "dominant-normal-form"],
});
