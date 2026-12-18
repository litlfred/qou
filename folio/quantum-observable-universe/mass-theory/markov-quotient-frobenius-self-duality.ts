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
  uses: ["thm:hecke-radical-is-tl-kernel", "prop:wedderburn-trace-identity"],
  proofs: ["prf:markov-quotient-frobenius-self-duality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split out of conj:frobenius-self-duality-forces-lp-dual-extraction (bean qou-zyed): the radical description, the quotient TL_{n+1}, non-degeneracy of the descended pairing and the self-duality isomorphism, proved in Lean (QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality). The LP shadow-price reading stays in the conjecture.",
    },
  ],
});
