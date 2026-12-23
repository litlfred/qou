import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-term-not-rank-one",
  title: "The five-term relation does not determine the $q$-dilogarithm evaluation",
  lean: { ref: "qou:QOU.FiveTermNotRankOne.not_rank_one", validation: "leanok" },
  uses: ["def:q-dilogarithm"],
  proofs: ["prf:five-term-not-rank-one"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["q-dilogarithm", "pentagon-identity", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Over any commutative ring $R$ and any $R$-algebra with a ring homomorphism to $\\mathbb{Q}$, where it was over an integral domain of characteristic zero and for algebras without torsion. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    { kind: "status", date: "2026-12-22", body: "Replaces conj:q-dilogarithm-unique, which claimed rank one and is false (owner card 2026-12-22, \"Replace it with the refutation\"; bean qou-4vnx). The conjecture and its sketch are in fsh-guts (retired-blocks/quantum-observable-universes). Lean: `QOU/Core/FiveTermNotRankOne.lean`, axioms propext, Classical.choice, Quot.sound; the homomorphism to $\\mathbb{Q}$ is a hypothesis there, and the Hecke example is checked in the text only." },
  ],
});
