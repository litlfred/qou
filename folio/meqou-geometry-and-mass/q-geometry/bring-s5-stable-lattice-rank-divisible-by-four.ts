import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-s5-stable-lattice-rank-divisible-by-four",
  title: "Every $S_5$-stable (or order-$5$-stable) sublattice in $H_1(B, \\mathbb{Z})^k$ of Bring's surface has rank divisible by $4$",
  lean: {
    ref: "qou:QOU.BringsSurface.RieraRodriguez.four_dvd_finrank_of_stable",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:brings-surface"],
  proofs: ["prf:bring-s5-stable-lattice-rank-divisible-by-four"],
  cites: ["riera-rodriguez-1992"],
  tags: ["brings-surface", "homology-lattice", "s5-action", "divisibility"],
});
