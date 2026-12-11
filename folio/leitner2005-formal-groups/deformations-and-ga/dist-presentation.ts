import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dist-presentation",
  title: "Proposition 5.2.2 ($\\mathrm{Dist}(G)$ as a quotient of $TX$)",
  lean: { ref: "leitner2005:Leitner2005.dist_groebner_shirshov_presentation", validation: "leanok" },
  proofs: ["prf:dist-presentation"],
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.dist_groebner_shirshov_presentation` (`Leitner2005/Thesis/FormalGroups.lean`, via `Leitner2005.DistPresentation`) proves, over a nontrivial commutative ring, that presentation data whose $p$-restricted normal monomials map to a basis of $\\mathrm{Dist}(G)$ give a normal-form basis, a Gröbner–Shirshov basis $\\{F_\\eta, G_{\\eta,\\zeta}\\}$ and an algebra isomorphism $TX/I\\cong\\mathrm{Dist}(G)$. The basis hypothesis is what Proposition 5.1.3 supplies; it is an assumption of the Lean theorem, not derived there. Existing declaration (stated there with arXiv numbering, Prop. 2.4 of \\cite{leitner2006}); re-compiled 2026-11-28 (`lean` 4.24.0, Mathlib `f897ebc`), `#print axioms` shows no `sorryAx`." },
  ],
  tags: ["presentation", "groebner-shirshov", "distribution-algebra"],
  uses: ["rem:dist-quotient-setup", "prop:field-normal-forms", "prop:field-gs-criterion", "prop:change-of-basis"],
  cites: ["leitner2005", "leitner2006"],
});
