import { remark } from "../../schema/builders";

export default remark({
  label: "rem:graded-trace-residue-cutoff",
  interprets: "prop:graded-trace-residue-vanishing",
  title: "Cutoff of the residue sum of the quantum dilogarithm",
  uses: [
    "prop:graded-trace-residue-vanishing",
    "conj:gs-residue-at-root-existence",
  ],
  tags: ["habiro-evaluation", "confinement-level", "quantum-dilogarithm"],
});
