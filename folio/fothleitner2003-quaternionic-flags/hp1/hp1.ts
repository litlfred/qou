import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quatrisson structures on $\\mathbb{HP}^1$",
  label: "chap:hp1",
  sections: [
    section({
      title: "The basis of $\\mathfrak{sp}_2$",
      label: "sec:sp2-basis",
      blocks: ["fl-hp1-introduction", "sp2-commutator-table", "fl-hp1-kappa", "fl-bruhat-quatrisson-hp1", "fl-bruhat-quatrisson-hp1-proof"],
    }),
    section({
      title: "The Bruhat quatrisson structure in coordinates",
      label: "sec:hp1-coordinates",
      blocks: ["fl-hp1-coset-representative", "hp1-radial-factor", "fl-hp1-rank"],
    }),
  ],
});
