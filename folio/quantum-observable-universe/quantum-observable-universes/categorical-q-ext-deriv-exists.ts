import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-ext-deriv-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalQExtDeriv.exists proves that the structure CategoricalQExtDeriv is inhabited, by the trivial witness $d = \\pi_V = \\mathrm{id}$ and $q = 1$ at the tensor unit; the structure imposes no laws on $d$, so the existence of $d_q = q^{-1}d + (1-q^{-1})\\pi_V \\circ d$ for a given quantum observable universe is not formalised." },
  ],
  title: "Existence of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.CategoricalQExtDeriv.exists",
    validation: "not_checked",
  },
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-exists"],
  tags: ["existence", "q-ext-deriv", "q-deformed"],
});
