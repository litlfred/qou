import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean ref repointed from the unresolved QOU.BraidsAndKnots.BraidKnot.AtomKnot.unique_up_to_markov (structure extensionality, no topological content) to markov_trace_eq_of_hecke_image_eq in atom-knot-unique.lean: the quotient map $B_{n+1} \\to H_n(q)^\\times$, $\\sigma_i \\mapsto \\sigma_i$, is constructed (heckeRep, relators checked), and two braids with equal image have equal value under every linear functional on $H_n(q)$, in particular the Ocneanu trace. The writhe normalisation is outside the statement. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-11-21", body: "Statement restated 2026-11-21 from \"closures are isotopic\" to \"closures have the same Markov trace\". Equal Hecke images do not give isotopic closures; the old proof treated the Hecke quadratic relation as Reidemeister II (round-trip audit pass 2, C03). The Lean `AtomKnot.unique_up_to_markov` proves only that two `AtomKnot` records with equal fields are equal (structure extensionality); it carries no topological content." },
  ],
  label: "prop:atom-knot-unique",
  title: "Uniqueness of the atom-knot up to Markov equivalence",
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotUnique.markov_trace_eq_of_hecke_image_eq",
    validation: "not_checked",
  },
  uses: ["prop:atom-knot-exists", "thm:jones-markov-trace"],
  tags: ["uniqueness", "atom-knot", "markov-equivalence"],
});
