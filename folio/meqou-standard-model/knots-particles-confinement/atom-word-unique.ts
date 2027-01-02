import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: atom_word_unique_markov in atom-word-unique.lean. Over a commutative ring with q a unit that is not a root of unity, two braids with the same image in H_n(q) (quotient map heckeRep, relators checked) have the same exponent sum (via the character sigma_i -> q, heckeChar_heckeRep), the same value under every Markov trace family on the Hecke tower (MarkovTraceFamily), and the same writhe-normalised Markov trace d * c^e(beta) * tr(T_beta) for all normalisation constants d, c. Isotopy of closures is not claimed. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  label: "prop:atom-word-unique",
  title: "Braids with equal Hecke image have equal Markov trace",
  lean: { ref: "qou:QOU.BraidKnot.AtomWordUnique.atom_word_unique_markov",
    validation: "not_checked",
  },
  uses: ["prop:atom-word-exists", "meqou-foundations:thm:jones-markov-trace"],
  tags: ["uniqueness", "atom-word", "markov-equivalence"],
});
