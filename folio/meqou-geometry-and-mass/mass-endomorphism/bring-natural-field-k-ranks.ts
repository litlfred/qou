import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-natural-field-k-ranks",
  renamedFrom: ["prop:borel-partial-resolution"],
  title: "Signatures, unit ranks, and indecomposable $K_3^{\\mathrm{ind}}$ and $K_5^{\\mathrm{ind}}$ ranks of the cyclotomic and Bring quintic fields",
  lean: { ref: "qou:QOU.AppendixSurreals.BorelPartialResolution.borel_partial_resolution_kGroups", validation: "not_checked" },
  proofs: ["prf:bring-natural-field-k-ranks"],
  uses: ["thm:number-order-borel-rank"],
  tags: ["borel-theorem", "k-theory", "bring-natural-fields", "explicit-dimensions"],
});
