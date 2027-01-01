import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-quotient-frobenius-self-duality",
  title:
    "The Markov quotient $H_{n+1}(q)/\\mathrm{rad}\\,\\tau \\cong TL_{n+1}(q+q^{-1})$ is a Frobenius algebra, self-dual through $a \\mapsto \\tau(a\\,\\cdot\\,)$",
  tags: ["frobenius-self-duality", "markov-trace", "temperley-lieb", "trace-radical", "lean"],
  lean: {
    ref: "qou:QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality.markov_quotient_frobenius_self_duality",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:hecke-radical-is-tl-kernel", "meqou-foundations:prop:hecke-separable-quantum-integers"],
  proofs: ["prf:markov-quotient-frobenius-self-duality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Restated over a commutative ring (owner, 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). Item 4 no longer counts dimensions: `tlTrace_perfect` divides by the Jucys–Murphy product on the blocks with at most two rows. Axioms propext, Classical.choice, Quot.sound only.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split out of conj:frobenius-self-duality-forces-lp-dual-extraction (bean qou-zyed): the radical description, the quotient TL_{n+1}, non-degeneracy of the descended pairing and the self-duality isomorphism, proved in Lean (QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality). The LP shadow-price reading stays in the conjecture.",
    },
  ],
});
