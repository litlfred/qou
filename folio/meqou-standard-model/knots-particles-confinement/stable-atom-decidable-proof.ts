import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stable-atom-decidable",
  title: "Proof that stability is decidable from the normal-form data",
  uses: ["prop:stable-atom-decidable", "prop:stability-matrix-form"],
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.StabilityDatum.decideStable_iff" },
});
