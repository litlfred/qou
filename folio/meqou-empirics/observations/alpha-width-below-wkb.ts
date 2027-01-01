import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-width-below-wkb",
  title: "A formation probability cannot raise the barrier width",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.no_preformation_of_width_gt" },
  uses: ["def:alpha-preformation-unity"],
  proofs: ["prf:alpha-width-below-wkb"],
  tags: ["alpha-decay", "preformation", "wkb"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-7rzo. The proved part of the former `conj:alpha-preformation-unity`. Lean: `NuclearBindingConjectures.width_le_wkb` is the bound, `no_preformation_of_width_gt` the second sentence." },
  ],
});
