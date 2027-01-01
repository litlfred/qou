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
  tags: ["surreal-numbers", "standard-part", "infinitesimal", "functor", "archimedean-limit"],
});
