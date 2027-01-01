import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-natural-field-k-ranks",
  title: "Signatures, unit ranks, and indecomposable $K_3^{\\mathrm{ind}}$ and $K_5^{\\mathrm{ind}}$ ranks of the cyclotomic and Bring quintic fields",
  lean: { ref: "qou:QOU.AppendixSurreals.BorelPartialResolution.borel_partial_resolution_kGroups" },
  uses: ["thm:number-order-borel-rank"],
  tags: ["borel-theorem", "k-theory", "bring-natural-fields", "explicit-dimensions"],
});
