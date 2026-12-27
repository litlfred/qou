import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:generator-choice",
  title: "Lemma 6 (Madlener–Reinert)",
  lean: { ref: "ugb:UGB.UnitalGroebner.GeneratorChoice.generator_choice", validation: "leanok" },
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
      kind: "status",
      date: "2026-12-26",
      body: "`provedIn` (madlenerreinert1993) removed: the lemma is proved here. The proof block now has a proof of this edition that follows the Lean step by step, over any commutative ring. The source's argument shows that $h$ itself has a representation with one top term; the division step needs this for $u \\cdot h \\cdot v$, which is what the new proof treats. The statement is reworded to say this: read literally, the printed one also asks for $\\mathrm{LT}(g_\\gamma) \\mid f_{i-1}$, which can fail (counterexample in the block; found by an independent reading on 2026-12-26).",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "**Formal status: proved.** `lean.ref` points at `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (`lean/UGB/UnitalGroebner/GeneratorChoice.lean`), stated on the library's Definitions 3–5 over any commutative ring: if $\\mathcal{G}$ is a unital Gröbner basis, $h$ lies in the ideal it generates, $f \\ne 0$ and $\\lambda\\,\\mathrm{LT}(u \\cdot h \\cdot v) = \\mathrm{LT}(f)$ with $\\lambda \\ne 0$, then $\\lambda'\\,\\mathrm{LT}(u' \\cdot g \\cdot v') = \\mathrm{LT}(f)$ for some $g \\in \\mathcal{G}$, $u', v' \\in \\mathcal{B}$ and $\\lambda' \\ne 0$. The Lean proof applies the Gröbner-basis property to $u \\cdot h \\cdot v$ itself and reads the coefficient of its leading monomial, so it needs no minimal representation; the narrative proof's S-polynomial argument is not formalised step by step. Non-vacuity: $\\mathcal{G} = \\{1\\}$ over $\\mathbb{Z}$ is a unital Gröbner basis and the lemma applies to $f = 2$. Axioms `propext`, `Classical.choice`, `Quot.sound`. Beans qou-v62n, qou-93to.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Lemma 6, which the source attributes to [MadRein], on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-22 by the status note above; kept as the record of the earlier state.* **Formal status: no formal proof.** No Lean statement formalizes Lemma 6, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.generator_choice` and `UGB.UnitalGroebner.lemma_generator_choice`, removed on 2026-11-28 because no block linked them, stated that a reduction step by a rewriting system uses one of its rules; that is not the lemma's claim that the divisor $h_i \\in I$ may be taken to be a generator $g_{\\gamma_i}$.",
    },
  ],
});
