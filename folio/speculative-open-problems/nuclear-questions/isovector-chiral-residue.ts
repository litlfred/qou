import { remark } from "../../schema/builders";

export default remark({
  label: "rem:isovector-chiral-residue",
  renamedFrom: ["meqou-standard-model:prop:isovector-chiral-residue"],
  interprets: "meqou-standard-model:def:strong-charge-symmetric",
  title: "Mirror nuclei and a constant from chirality",
  lean: { ref: "qou:QOU.BraidKnot.binding_isovector_mirror_from_chiral", validation: "not_checked" },
  tags: ["isovector", "chirality", "mirror-nuclei", "negative-result"],
  uses: [
    "meqou-standard-model:def:atomic-braid",
    "meqou-standard-model:def:strong-charge-symmetric",
    "meqou-standard-model:rem:archimedean-chirality",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Was a conditional proposition of the nuclear chapter. Its conclusion is arithmetic on the assumed form of b (Lean: binding_isovector_mirror_from_chiral). New here: with strong charge symmetry the assumed form forces kappa = 0 for the strong part." },
  ],
});
