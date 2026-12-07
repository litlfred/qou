import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-symmetric-normalization-reading",
  title: "The superseded electroweak reading of $\\mathcal{N}_{\\rm sym}(q)$",
  interprets: "def:weak-symmetric-normalization",
  uses: [
    "def:weak-symmetric-normalization",
    "conj:gram-determinant-plancherel-ratio",
    "prop:weak-spectral-completeness",
    "conj:electroweak-higgs-torus-link-triplet",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Split out of `conj:weak-symmetric-normalization` when that block was restated as `def:weak-symmetric-normalization` (owner card 2026-12-07 15:34Z, \"Make it a definition plus a remark\"; bean `qou-z4ti`). The prose is the former block's, unchanged except that it now says the reading is superseded. The premises of the reading are bundled in the Lean class `QOU.BraidsAndKnots.WeakSymmetricNormalization` (no instance).",
    },
  ],
});
