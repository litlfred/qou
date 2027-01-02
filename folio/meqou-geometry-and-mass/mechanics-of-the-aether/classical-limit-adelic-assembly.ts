import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:classical-limit-functor",
  label: "rem:classical-limit-adelic-assembly",
  title:
    "Adelic-assembly reading of $\\mathcal{L}$ and phase-decoherence non-fullness",
  uses: [
    "meqou-foundations:def:classical-limit-functor",
    "meqou-foundations:def:adelic-base-ring",
  ],
  tags: [
    "classical-limit",
    "adelic-assembly",
    "realization-tower",
    "decoherence",
    "q-to-1",
  ],
});
