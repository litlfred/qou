import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strength-of-the-line",
  title: "Binding the strands to the line fixes the strength of the line",
  tags: ["standard-model", "crossing", "hypercharge", "line"],
  proofs: ["prf:strength-of-the-line"],
  lean: { ref: "qou:QOU.StandardModel.bound_scales", validation: "leanok" },
  uses: ["def:standard-model", "prop:matter-without-roots", "meqou-foundations:def:bound-to-a-line", "meqou-foundations:def:hecke-strand", "meqou-foundations:def:strand-force", "meqou-foundations:thm:volume-form-root-of-q"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "DRAFT, waits for the owner's card on the exact wording. Lean: QOU/StandardModel/BoundToLine.lean, no sorry: bound_scales (items 1 and 2, in any commutative group), bound_of_one_scale (item 3, in any braided linear category), exists_bound_model (item 4), bound_iff_connecting (item 5, in any commutative group without torsion; that the connecting strand crosses itself by -s_V s_W/T is by hand). Item 5 is the identity found by the checker of #22862. The models are those of FreeLineCrossing.lean." },
  ],
});
