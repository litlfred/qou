import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-figure-8-row-theorem",
  of: "prop:b1-figure-8-row-theorem",
  title: "Proof of the depth correspondence is theorem-level at the figure-8 row (Bloch--Suslin + Murakami--Murakami)",
  uses: ["prop:b1-figure-8-row-theorem", "prop:depth-2-identification-bloch-suslin", "prop:borel-partial-resolution"],
  cites: [
    "murakami-murakami2001",
    "andersen-hansen2006",
    "murakami2008-acta-vietnam",
  ],
});
