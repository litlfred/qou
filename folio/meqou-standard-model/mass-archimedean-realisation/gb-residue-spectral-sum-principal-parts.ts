import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gb-residue-spectral-sum-principal-parts",
  interprets: "meqou-geometry-and-mass:prop:gb-residue-spectral-sum",
  title: "Principal parts and filtration levels in the residue spectral sum",
  uses: [
    "meqou-geometry-and-mass:prop:gb-residue-spectral-sum",
    "def:cyclotomic-principal-part",
    "prop:no-nonzero-habiro-dilogarithm",
    "meqou-foundations:prop:graded-trace-additive-cutoff",
  ],
  cites: ["lang2002algebra"],
  tags: ["mass", "residue", "cyclotomic", "habiro-evaluation"],
});
