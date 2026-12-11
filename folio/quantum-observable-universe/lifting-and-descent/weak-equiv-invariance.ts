import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-equiv-invariance",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration weak_equiv_invariance returns the invariance $\\tau_n = \\tau_m$ under weak equivalence from fields of the context class WeakEquivInvarianceContext, so it assumes the conclusion; a derivation from the cosimplicial crossed groupoid structure is not formalised." },
  ],
  lean: { ref: "qou:QOU.Torsion.WeakEquiv.weak_equiv_invariance_of_descent",
    validation: "not_checked",
  },
  title: "Weak equivalence invariance of physical states",
  tags: ["weak-equivalence", "vacuum-state", "physical-states"],
  uses: [
    "prop:cosimplicial-crossed-groupoid",
    "prop:vacuum-state",
    "prop:descent-eigenspaces",
  ],
  proofs: ["prf:weak-equiv-invariance"],
});
