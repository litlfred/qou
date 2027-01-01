import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-triplet-quadratic-extension",
  title: "The weak triplet on the quadratic extension by $q$",
  proofs: ["prf:weak-triplet-quadratic-extension"],
  lean: { ref: "qou:QOU.StandardModel.QuadraticExtensionTriplet.weak_triplet_quadratic_extension" },
  uses: [
    "meqou-foundations:prop:adjoint-triplet-quadratic-extension",
    "meqou-standard-model:prop:weak-triplet-vertex",
  ],
  tags: ["electroweak", "w-boson", "hypercharge", "bar-involution"],
});
