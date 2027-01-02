import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-nucleon-chain",
  title: "Proof that the canonical closure is a chain of $A$ nucleon links whose group needs $2A+1$ meridians",
  uses: [
    "prop:canonical-closure-nucleon-chain",
    "def:canonical-braid-interface-composition",
    "meqou-foundations:prop:closed-braid-connected-sum",
    "prop:nucleon-link-cover-nonabelian",
  ],
  cites: ["birman1974", "baader-blair-kjuchukova2021", "grushko1940", "stallings1965"],
  citedSteps: [{ cite: "birman1974" }],
});
