import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to remark under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). The weight facts moved to prop:chain-ring-linking-weights; that crossing energy is proportional to the weight, and the activation energy, are a reading. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-mass-organic/." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (heuristic); partly provable.** With def:crossing-energy and the standard all-positive diagrams, E(chain) = 2(N−1)q and E(ring T(2,N)) = Nq exactly, so both are 2q·(linking number) and \"ring lower for N = 6\" is a proposition (diagram-dependent, not a link invariant). The barrier/activation-energy part is heuristic. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "caveat", date: "2026-11-16", body: "**Demoted to conjecture (owner, 2026-11-16).** The topological input is correct: the chain $\\mathcal{C}_N$ carries total linking number $N-1$ and the threaded ring $T(2,N)$ carries linking number $N/2$, the value of the reduced Alexander polynomial $\\tilde\\Delta$ at $t=1$. The claim that crossing energy is proportional to this weight has no derivation in the corpus, so the statement is a conjecture. Earlier text called $\\tilde\\Delta$ the Alexander polynomial; the true Alexander polynomial of a link with two or more components vanishes at $t=1$." },
  ],
  label: "rem:ring-closure-barrier",
  renamedFrom: ["conj:ring-closure-barrier"],
  interprets: "prop:chain-ring-linking-weights",
  title: "Reading: the ring-closure energy barrier as braid rearrangement",
  tracking: ["qou-lg07"],
  tags: [
    "ring-closure",
    "energy-barrier",
    "braid",
    "rearrangement",
    "activation-energy",
    "topological",
    "crossing-energy",
  ],
  lean: { ref: "qou:QOU.Organic.alexanderWeightDifference",
    validation: "not_checked",
  },
  uses: ["prop:chain-ring-linking-weights", "def:molecular-hopf-ring"],
});
