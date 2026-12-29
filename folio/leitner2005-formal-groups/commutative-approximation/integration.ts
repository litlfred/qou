import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:integration",
  title: "Proposition 6.2.13 (Integration)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistIntegration.integration", validation: "leanok" },
  proofs: ["prf:integration"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "`provedIn` removed: the result is proved here. The proof block (section \"Proof (this edition)\") writes out every step, and the Lean theorem in `lean.ref` proves the statement over any nontrivial commutative ring of characteristic $p$." },
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistIntegration.integration` (`Leitner2005/Thesis/DistIntegration.lean`) proves the statement over a nontrivial commutative ring of characteristic $p$, with the $H_i$ commutative. The hypotheses are those of SPL1 on letters: $\\star_1$ is filtered, has internal symmetry, satisfies the Gröbner–Shirshov condition 6.2.4.1(a) and is strongly multiplicative (6.2.7.1), modulo $I\\otimes TX + TX\\otimes I$ (erratum E6.16). The left-slot law 6.2.4.1(b) and strict non-commutativity are not used. The conclusion includes that $G$ is 1-geometric with the subgroups $H_i$ (erratum E6.22). `ofGroup`, `ofGroup_isGS` and `ofGroup_isStronglyMultiplicative` show that every such group satisfies the hypotheses. `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`. Earlier ref: `Leitner2005.skew_poisson_integrates`, the preprint's Theorem 3.7, whose hypotheses are different." },
  ],
  tags: ["integration", "skew-poisson", "formal-group"],
  uses: ["def:spl1", "rem:bialgebra-on-cx", "lem:commutator-lemma", "prop:cartier-duality"],
  cites: ["leitner2005", "leitner2006"],
});
