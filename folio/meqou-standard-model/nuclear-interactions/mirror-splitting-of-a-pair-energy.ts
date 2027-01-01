import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mirror-splitting-of-a-pair-energy",
  title: "The mirror difference of a pair energy is linear in the charge",
  lean: { ref: "qou:QOU.Nuclear.CoulombMirror.mirror_split_eq" },
  proofs: ["prf:mirror-splitting-of-a-pair-energy"],
  uses: ["prop:quark-charge-pairs-isobaric-line"],
  tags: ["mirror-nuclei", "coulomb", "isospin", "charge-symmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, Coulomb and isospin cluster). Lean, sorry-free: `CoulombMirror.mirror_split_eq` (a), `CoulombMirror.pairEnergy_one_sub_of_mulVec_one` (b), `ArrangementComplement.sum_powersetCard_compl_symm` and `sup'_powersetCard_compl_symm` in the same namespace (c). The form with row sums and the converse of (b) are not in Lean." },
  ],
});
