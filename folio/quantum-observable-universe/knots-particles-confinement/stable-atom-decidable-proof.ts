import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stable-atom-decidable",
  title: "Proof of Stability is decidable for any (Z, N) at fixed q",
  uses: ["prop:stable-atom-decidable"],
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.StabilityDatum.decideStable_iff" },
});
