import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-equiv-invariance",
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "Hypotheses made explicit (owner card 2026-12-11, \"Apply all\"): $A = \\mathcal{O}(G)$, cofaces acting through prolongation, and positivity of the vacuum for the GNS clause; the vacuum state is written $\\varphi$, keeping $\\tau$ for the fibre functor. The Lean declaration `weak_equiv_invariance_of_descent` takes hypotheses 1 and 2 as `hτ` (descent compatibility) and `ha` (restrictions related by descent) and derives invariance along any zigzag; the GNS clause is not formalised." },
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
