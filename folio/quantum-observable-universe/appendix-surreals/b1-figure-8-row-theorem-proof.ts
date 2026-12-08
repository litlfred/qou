import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-figure-8-row-theorem",
  of: "conj:b1-figure-8-row-theorem",
  title: "Argument for the depth correspondence at the figure-8 row (Bloch--Suslin + Murakami--Murakami)",
  uses: ["conj:b1-figure-8-row-theorem", "conj:depth-2-identification-bloch-suslin", "prop:borel-partial-resolution"],
  cites: [
    "murakami-murakami2001",
    "andersen-hansen2006",
    "murakami2008-acta-vietnam",
  ],
});
