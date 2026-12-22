import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:generator-choice",
  title: "Lemma 6 (Madlener–Reinert)",
  lean: { ref: "ugb:UGB.UnitalGroebner.GeneratorChoice.generator_choice", validation: "not_checked" },
  tags: ["groebner-basis", "division", "generator"],
  meta: {
    paperNumber: "6",
    paperLocation: "§2, p. 6",
    attribution: "madlenerreinert1993",
    formalStatus: "proved",
  },
  uses: ["def:division-algorithm", "def:groebner-basis", "def:unital"],
  cites: ["madlenerreinert1993"],
  proofs: ["prf:generator-choice"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Lemma 6, which the source attributes to [MadRein], on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved in Lean in the generality of the statement: $R$ any commutative ring, $A$ an $R$-algebra with an $R$-basis indexed by a well-ordered set (`UGB.UnitalGroebner.GeneratorChoice.generator_choice`, axioms propext, Classical.choice, Quot.sound). If $f \\neq 0$, $h \\in I$ and $\\lambda \\LT(u \\cdot h \\cdot v) = \\LT(f)$, there are $g \\in \\mathcal{G}$, $u', v' \\in \\mathcal{B}$ and $\\lambda' \\neq 0$ with $\\lambda' \\LT(u' \\cdot g \\cdot v') = \\LT(f)$. The formal proof is shorter than the printed one: Definition 5.1 already bounds every term of the representation of $u \\cdot h \\cdot v$ by its leading monomial, so some term reaches it and no $S$-polynomial is needed. Beans qou-93to, qou-v62n.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "(Superseded 2026-12-22 by the status note above.) **Formal status: no formal proof.** No Lean statement formalizes Lemma 6, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.generator_choice` and `UGB.UnitalGroebner.lemma_generator_choice`, removed on 2026-11-28 because no block linked them, stated that a reduction step by a rewriting system uses one of its rules; that is not the lemma's claim that the divisor $h_i \\in I$ may be taken to be a generator $g_{\\gamma_i}$.",
    },
  ],
});
