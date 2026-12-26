import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-stable-sublattice-ranks",
  of: "prop:bring-stable-sublattice-ranks",
  title: "Proof: Ranks of S5-stable lattices in the homology of Bring's surface are multiples of 4",
  uses: ["prop:bring-stable-sublattice-ranks"],
  lean: { ref: "qou:QOU.ShellCondensation.BringLatticeRanks.four_dvd_finrank_of_isotypic" },
});
