import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-s5-stable-lattice-rank-divisible-by-four",
  renamedFrom: ["prop:bring-lattice-ranks"],
  title: "Every $S_5$-stable (or order-$5$-stable) sublattice in $H_1(B, \\mathbb{Z})^k$ of Bring's surface has rank divisible by $4$",
  lean: {
    ref: "qou:QOU.BringsSurface.RieraRodriguez.four_dvd_finrank_of_stable"
  },
  uses: ["meqou-foundations:def:brings-surface", "meqou-foundations:def:brings-coordinate-ring"],
  proofs: ["prf:bring-s5-stable-lattice-rank-divisible-by-four"],
  cites: ["riera-rodriguez-1992"],
  tags: ["brings-surface", "homology-lattice", "s5-action", "divisibility"],
});
