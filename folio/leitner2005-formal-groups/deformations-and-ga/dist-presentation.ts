import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dist-presentation",
  title: "Proposition 5.2.2 ($\\mathrm{Dist}(G)$ as a quotient of $TX$)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistPresentationFull.dist_presentation", validation: "leanok" },
  proofs: ["prf:dist-presentation"],
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.dist_groebner_shirshov_presentation` (`Leitner2005/Thesis/FormalGroups.lean`, via `Leitner2005.DistPresentation`) proves, over a nontrivial commutative ring, that presentation data whose $p$-restricted normal monomials map to a basis of $\\mathrm{Dist}(G)$ give a normal-form basis, a Gröbner–Shirshov basis $\\{F_\\eta, G_{\\eta,\\zeta}\\}$ and an algebra isomorphism $TX/I\\cong\\mathrm{Dist}(G)$. The basis hypothesis is what Proposition 5.1.3 supplies; it is an assumption of the Lean theorem, not derived there. Existing declaration (stated there with arXiv numbering, Prop. 2.4 of \\cite{leitner2006}); re-compiled 2026-11-28 (`lean` 4.24.0, Mathlib `f897ebc`), `#print axioms` shows no `sorryAx`." },
    { kind: "note", date: "2026-12-04", body: "Supersedes the last two sentences of the 2026-11-28 note: the basis hypothesis is now discharged. `Leitner2005.Thesis.DistPresentationFull.dist_presentation` (`Leitner2005/Thesis/DistPresentationFull.lean`) proves the proposition for every formal group law over a nontrivial commutative ring of prime characteristic $p$, with no hypothesis beyond these. The generators are $\\eta_{i,r}=\\delta_{x_i^{p^r}}$ of weight $p^r$ in lexicographic order; $F(\\eta)$ and $\\tilde\\pi(\\eta,\\zeta)$ are the expansions of $\\eta^p$ and $\\eta\\zeta-\\zeta\\eta$ in the multiplicative basis of Proposition 5.1.3, and they have strictly smaller weight because the would-be leading coefficients $p!$ and $\\binom{d+e}{d}-\\binom{e+d}{e}$ vanish. The normal-form words correspond to multi-indices through base-$p$ digits (`wordEquiv`), and each word evaluates to the ordered product $\\delta^J_<$ (`evalMA_word`). Compiled 2026-12-04 with lean-direct; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["presentation", "groebner-shirshov", "distribution-algebra"],
  uses: ["rem:dist-quotient-setup", "prop:field-normal-forms", "prop:field-gs-criterion", "prop:change-of-basis"],
  cites: ["leitner2005", "leitner2006"],
});
