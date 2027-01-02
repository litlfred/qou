import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-equiv-invariance",
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "No longer assumes the cosimplicial crossed groupoid structure: the zigzag is one of prolongation and descent maps between adjacent levels, which is all the argument used. Prolongation and descent are not cofaces and codegeneracies of one cosimplicial object (prop:tangent-cosimplicial-group, part 3; owner card 2026-12-22, \"Restate with the working maps\"). Hypotheses (H) and (C) are unchanged." },
    { kind: "note", date: "2026-12-11", body: "Hypotheses stated (owner standing rule 2026-12-11, rule 2): the statement now names (H), through prop:vacuum-state, and (C), restriction through descent; the Lean weak_equiv_invariance_of_descent takes them as hτ and ha. The vacuum state is R-valued, as in prop:vacuum-state. The GNS sentence, which needs positivity of τ, moved to rem:weak-equiv-gns-vectors (rule 3)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration weak_equiv_invariance returns the invariance $\\tau_n = \\tau_m$ under weak equivalence from fields of the context class WeakEquivInvarianceContext, so it assumes the conclusion; a derivation from the cosimplicial crossed groupoid structure is not formalised." },
  ],
  lean: { ref: "qou:QOU.Torsion.WeakEquiv.weak_equiv_invariance_of_descent",
    validation: "not_checked",
  },
  title: "Weak equivalence invariance of physical states",
  tags: ["weak-equivalence", "vacuum-state", "physical-states"],
  uses: [
    "prop:vacuum-state",
    "prop:descent-eigenspaces",
  ],
  proofs: ["prf:weak-equiv-invariance"],
});
