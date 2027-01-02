import { definition } from "../../schema/builders";

export default definition({
  label: "def:surreal-standard-part-functor",
  renamedFrom: ["def:standard-part-functor"],
  defines: ["standard-part-functor"],
  title: "Standard-part homomorphism and functor from finite surreals to $\\mathbb{R}$",
  lean: {
    ref: "qou:QOU.AppendixSurreals.standardPart",
    validation: "not_checked",
  },
  uses: ["def:surreal-birthday-grading"],
  cites: ["robinson1966", "alling1987"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Bean qou-elyb. Lean for the functor and its properties 1 to 3: QOU.AppendixSurreals.standard_part_functor_every_item in QOU/Transcendental/Observations/SurrealCoefficientRings.lean, from MathlibExt.StructureConstants.structure_constant_functor_every_item (MathlibExt/CategoryTheory/StructureConstantFunctor.lean), for every commutative ring, subring and ring homomorphism." },
  ],
  tags: ["surreal-numbers", "standard-part", "infinitesimal", "functor", "archimedean-limit"],
});
