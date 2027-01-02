import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-fixed-normal-forms",
  proofs: ["prf:bar-fixed-normal-forms"],
  renamedFrom: ["conj:bar-involution-invariance", "prop:bar-involution-invariance"],
  title: "The bar involution fixes no standard basis element except $1$",
  lean: {
    ref: "qou:HeckeTemperleyLieb.BarFixedNormalForms.bar_fixed_normal_forms",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:bar-involution", "meqou-foundations:prop:hecke-standard-basis"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["bar-involution", "invariance", "hecke-algebra", "standard-basis", "writhe"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces `conj:bar-involution-invariance` (bean qou-skf0), which claimed that every Hecke normal form of the pair-production engine is bar-invariant. Item (3) here shows that the only bar-invariant normal form is 1; the engine was not defined anywhere. What does hold for a folded pair, invariance of the sum, is item (4)." },
  ],
});
