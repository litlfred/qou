import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quatrisson structures on $\\mathbb{HP}^1$",
  label: "chap:hp1",
  sections: [
    section({
      title: "The basis of $\\mathfrak{sp}_2$",
      label: "sec:sp2-basis",
      blocks: ["sp2-commutator-table"],
    }),
    section({
      title: "The Bruhat quatrisson structure in coordinates",
      label: "sec:hp1-coordinates",
      blocks: ["hp1-radial-factor"],
    }),
  ],
});
