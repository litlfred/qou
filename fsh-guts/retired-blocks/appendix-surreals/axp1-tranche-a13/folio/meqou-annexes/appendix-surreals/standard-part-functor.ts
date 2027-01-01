import { definition } from "../../schema/builders";

export default definition({
  label: "def:standard-part-functor",
  defines: ["standard-part-functor"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.standardPart",
    validation: "not_checked",
  },
  title: "standard-part map $\\mathrm{st} : \\mathbf{No}_{\\mathrm{fin}} \\to \\mathbb{R}$",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "standard-part",
    "nonstandard-analysis",
    "archimedean",
    "functor",
  ],
  uses: ["meqou-foundations:def:surreal-standard-part-functor", 
    "def:birthday-grading",
  ],
  cites: ["robinson1966", "alling1987"],
});
