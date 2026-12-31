import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-five-strand-count",
  title: "Five strands from Bring's S₅ symmetry (conditional)",
  uses: [
    "def:color-tube-coordinates",
    "lem:bring-map-euler-characteristic",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrandCount.strandCount_eq_five",
  },
  proofs: ["prf:bring-five-strand-count"],
  tags: ["brings-surface", "strand-count", "levi-grading", "combinatorial-map"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:strand-count-from-bring`) under bean `qou-axp1` Tranche A3. Machine-checked sorry-free in `QOU/StandardModel/StrandCountFromBring.lean` (`strandCount_eq_five`, alongside `isospin_count`, `five_odd`, `bring_genus_eq_four`, `strandCount_of_genus`).",
    },
  ],
});
