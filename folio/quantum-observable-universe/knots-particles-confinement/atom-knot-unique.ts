import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: atom_knot_unique_markov in atom-knot-unique.lean. Over a commutative ring with q a unit that is not a root of unity, two braids with the same image in H_n(q) (quotient map heckeRep, relators checked) have the same exponent sum (via the character sigma_i -> q, heckeChar_heckeRep), the same value under every Markov trace family on the Hecke tower (MarkovTraceFamily), and the same writhe-normalised Markov trace d * c^e(beta) * tr(T_beta) for all normalisation constants d, c. Isotopy of closures is not claimed. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  label: "prop:atom-knot-unique",
  title: "Uniqueness of the atom-knot up to Markov equivalence",
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotUnique.atom_knot_unique_markov",
    validation: "not_checked",
  },
  uses: ["prop:atom-knot-exists", "thm:jones-markov-trace"],
  tags: ["uniqueness", "atom-knot", "markov-equivalence"],
});
