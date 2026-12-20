import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Deformations and $\\mathbb{G}_a^n$",
  label: "chap:deformations-and-ga",
  sections: [
    section({
      title: "Multiplicative basis",
      label: "sec:multiplicative-basis",
      blocks: [
        "deformations-ga-setting",
        "multiplicative-basis-setup",
        "multiplicative-basis",
        "change-of-basis",
        "change-of-basis-proof",
        "change-of-basis-remarks",
      ],
    }),
    section({
      title: "$\\mathrm{Dist}(G)$ as a quotient",
      label: "sec:dist-as-quotient",
      blocks: [
        "dist-quotient-setup",
        "dist-presentation",
        "dist-presentation-proof",
        "s-polynomials",
      ],
    }),
  ],
});
