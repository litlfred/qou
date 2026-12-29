import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gb-residue-spectral-sum-principal-parts",
  interprets: "prop:gb-residue-spectral-sum",
  title: "Principal parts and filtration levels in the residue spectral sum",
  uses: [
    "prop:gb-residue-spectral-sum",
    "def:cyclotomic-principal-part",
    "conj:gs-residue-at-root-existence",
    "prop:graded-trace-residue-vanishing",
  ],
  cites: ["lang2002algebra"],
  tags: ["mass", "residue", "cyclotomic", "habiro-evaluation"],
});
