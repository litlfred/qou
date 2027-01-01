import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:hecke-interface-band-excludes-branching-weights",
  renamedFrom: ["cor:interface-never-realises-isospin-weight"],
  title: "Strict separation between the affine Hecke interface interval $[z - h, z]$ and the two-strand branching weights",
  lean: {
    ref: "qou:QOU.QBeta.GramSignature.interface_never_equals_isospin_weight",
    validation: "leanok",
  },
  uses: ["prop:hecke-h2-h3-bratteli-branching-weights"],
  proofs: ["prf:hecke-interface-band-excludes-branching-weights"],
  tags: ["hecke-algebra", "bratteli-diagram", "ordered-ring", "impossibility", "temperley-lieb"],
});
