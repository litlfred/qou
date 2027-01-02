import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-five-strand-count",
  renamedFrom: ["prop:strand-count-from-bring"],
  title: "Five strands from Bring's S₅ symmetry (conditional)",
  uses: [
    "meqou-foundations:prop:odd-rank-exterior-chirality",
    "def:color-tube-coordinates",
    "lem:bring-map-euler-characteristic",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrandCount.strand_count_every_item",
  },
  proofs: ["prf:bring-five-strand-count"],
  tags: ["brings-surface", "strand-count", "levi-grading", "combinatorial-map"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.StrandCount.strand_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`StrandCountFromBring.lean`: `strandCount_eq_five`, `isospin_count`, `five_odd`, `bring_genus_eq_four`, `strandCount_of_genus`), conditional on the hypothesis that strand relabellings match Bring's S5 symmetries; that hypothesis and the three-strand first block are inputs.",
    },
  ],
});
