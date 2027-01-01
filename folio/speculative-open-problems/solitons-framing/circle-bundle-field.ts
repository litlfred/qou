import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:circle-bundle-field",
  title: "An abelian self-dual field on a circle bundle times a line",
  lean: { ref: "qou:Bogomolny.circleBundle_dual_iff", validation: "not_checked" },
  proofs: ["prf:circle-bundle-field"],
  tags: ["self-duality", "contact-form", "abelian"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean: `circleBundle_dual_iff` in MathlibExt/BogomolnyReduction.lean is weaker than the page: it starts from the differentiated form and assumes that the star exchanges the two planes. It holds over any commutative ring, with a unit in place of the exponential and the two exchanged two-forms linearly independent." },
  ],
});
