import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-interface-band-excludes-branching-weights",
  title: "Proof of cor:hecke-interface-band-excludes-branching-weights",
  proves: "cor:hecke-interface-band-excludes-branching-weights",
  tags: ["hecke-algebra", "bratteli-diagram", "ordered-ring", "impossibility", "temperley-lieb"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.interface_never_equals_isospin_weight", validation: "leanok" },
  uses: ["cor:hecke-interface-band-excludes-branching-weights", "prop:hecke-h2-h3-bratteli-branching-weights"],
});
