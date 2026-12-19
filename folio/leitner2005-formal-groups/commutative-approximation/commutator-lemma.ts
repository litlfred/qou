import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:commutator-lemma",
  title: "Lemma 6.2.6 (Commutators of ordered words)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistCommutator.commutator_lemma", validation: "leanok" },
  proofs: ["prf:commutator-lemma"],
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `Leitner2005.Thesis.DistCommutator.commutator_lemma` (`Leitner2005/Thesis/DistCommutator.lean`) proves the lemma for any presentation data of Proposition 5.2.2 over a commutative ring. $\\pi_<(\\eta,\\zeta)$ is $\\tilde\\pi(\\eta,\\zeta)$ for $\\eta > \\zeta$ and $0$ otherwise (`piGen`), extended to words by the left-slot law (`piLeft`) and the right-slot law (`piW`); the congruence is stated in the presented algebra $TX/I$. The proof follows the printed one with errata E6.14 and E6.15 applied. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["commutator", "bi-derivation", "ordered-words"],
  uses: ["prop:dist-presentation"],
  cites: ["leitner2005"],
});
