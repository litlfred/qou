import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-all-braids",
  title: "All braids on $n$ strands lie in the same filtration levels",
  proofs: ["prf:confinement-level-all-braids"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ConfinementLevelOfBlocks.confinement_every_item",
    validation: "validated",
  },
  uses: ["def:confinement-level", "prop:confinement-level-exists"],
  tags: ["confinement", "filtration", "braid"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.ConfinementLevelOfBlocks.confinement_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "status", date: "2026-12-24", body: "Reworded as the reason the confinement level is read from the trace: the statement about membership in J^\u2113 is unchanged (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb)." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Bean qou-51qt. Lean: `mem_iff_of_isUnit` for invertible elements, `braid_mem_iff` for the image of every braid word, `braid_mem_iff_braid_mem` for the comparison of two braids. The Lean statement takes any family of nonzero central idempotents, over any commutative ring in which $q$ is invertible, and any energies in a linear order; `mem_iff_eq_sum` identifies the ideal with the sum of the blocks.",
    },
  ],
});
