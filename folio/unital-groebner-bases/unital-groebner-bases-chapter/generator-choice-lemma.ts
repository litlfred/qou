import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:generator-choice",
  title: "Lemma 6 (Madlener–Reinert)",
  tags: ["groebner-basis", "division", "generator"],
  meta: {
    paperNumber: "6",
    paperLocation: "§2, p. 6",
    attribution: "madlenerreinert1993",
    formalStatus: "none",
  },
  uses: ["def:division-algorithm", "def:groebner-basis", "def:unital"],
  tracking: ["qou-v62n"],
  provedIn: { cite: "madlenerreinert1993", locator: "§3 (reduction by unital Gröbner generators)" },
  cites: ["madlenerreinert1993"],
  proofs: ["prf:generator-choice"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Lemma 6, which the source attributes to [MadRein], on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: no formal proof.** No Lean statement formalizes Lemma 6, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.generator_choice` and `UGB.UnitalGroebner.lemma_generator_choice`, removed on 2026-11-28 because no block linked them, stated that a reduction step by a rewriting system uses one of its rules; that is not the lemma's claim that the divisor $h_i \\in I$ may be taken to be a generator $g_{\\gamma_i}$.",
    },
  ],
});
