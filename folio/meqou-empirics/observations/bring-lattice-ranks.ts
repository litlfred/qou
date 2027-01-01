import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-lattice-ranks",
  title: "Symmetric sublattices in the homology of Bring's surface have rank divisible by four",
  tags: ["brings-surface", "period-lattice", "S5-symmetry", "magic-numbers"],
  uses: ["meqou-geometry-and-mass:prop:bring-s5-stable-lattice-rank-divisible-by-four", "meqou-foundations:def:brings-coordinate-ring"],
  cites: ["riera-rodriguez-1992"],
  lean: { ref: "qou:QOU.BringsSurface.RieraRodriguez.four_dvd_finrank_of_stable" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:magic-numbers-bring. Lean: four_dvd_finrank_of_stable and finrank_ne_magic_of_stable (QOU/BringsSurface/RieraRodriguezHomologyAction.lean), over Module.End.sub_one_dvd_finrank_int_of_geom_sum_eq_zero (MathlibExt/StableRankCyclotomic.lean). They need only the stability under the automorphism of order 5, with the integer matrix of Riera-Rodriguez 1992. An earlier module, QOU.ShellCondensation.BringLatticeRanks, has the same divisibility by isotypic components, with the isotypic type as a hypothesis. Literature: the S5 action on H_1 is Riera-Rodriguez 1992; the divisibility is the standard fact that a lattice with an automorphism of prime order p and no invariants is a module over the ring of p-th roots of unity.",
    },
  ],
});
