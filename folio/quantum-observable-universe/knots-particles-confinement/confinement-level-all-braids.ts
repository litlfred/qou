import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-all-braids",
  title: "All braids on $n$ strands have the same confinement level",
  proofs: ["prf:confinement-level-all-braids"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ConfinementLevelOfBraids.braid_mem_iff",
    validation: "validated",
  },
  uses: ["def:confinement-level", "prop:confinement-level-exists"],
  tags: ["confinement", "filtration", "braid"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Bean qou-51qt. Lean: `mem_iff_of_isUnit` for invertible elements, `braid_mem_iff` for the image of every braid word, `braid_mem_iff_braid_mem` for the comparison of two braids. The Lean statement takes any family of nonzero central idempotents, over any commutative ring in which $q$ is invertible, and any energies in a linear order; `mem_iff_eq_sum` identifies the ideal with the sum of the blocks.",
    },
  ],
});
