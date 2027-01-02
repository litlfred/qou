import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strength-of-the-line",
  title: "Binding the strands to the line fixes the strength of the line",
  tags: ["standard-model", "crossing", "hypercharge", "line"],
  proofs: ["prf:strength-of-the-line"],
  lean: { ref: "qou:QOU.StandardModel.strength_of_bound_line", validation: "leanok" },
  uses: ["def:standard-model", "meqou-foundations:def:elementary-strand", "prop:matter-without-roots", "meqou-foundations:def:bound-to-a-line", "meqou-foundations:def:hecke-strand", "meqou-foundations:def:strand-force", "meqou-foundations:thm:volume-form-root-of-q"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "DRAFT, waits for the owner's card on the exact wording. Lean: QOU/StandardModel/BoundToLine.lean, no sorry: strength_of_bound_line (items 1 and 2, in any braided linear category with the conditions of the proposition; the arithmetic is bound_scales), bound_of_one_scale (item 3, in any braided linear category), exists_bound_model and two_ne_three_zpow (item 4; that different scales exclude being bound is scale_unique, and that its conditions hold over a field is by hand), bound_iff_connecting (item 5, in any commutative group without torsion; that the connecting strand crosses itself by -s_V s_W/T on mixed states is by hand). Item 5 is the identity found by the checker of #22862. The models are those of FreeLineCrossing.lean." },
  ],
});
