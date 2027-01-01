import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-plancherel-row-law",
  title: "Rows of a $q$-Plancherel random diagram: law of large numbers with a rate",
  tags: ["q-plancherel", "asymptotic-plancherel", "law-of-large-numbers", "lean"],
  lean: {
    ref: "qou:QOU.QPlancherelRowLaw.row_column_law",
    validation: "leanok",
  },
  cites: ["feray-meliot2012"],
  uses: ["meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration", "prop:q-plancherel-identities"],
  proofs: ["prf:q-plancherel-row-law"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Proves in Lean the first-order half of clause 2 of conj:q-plancherel-asymptotic-skeleton, which cited Féray–Méliot (arXiv 1001.2180v2, §1.2, first theorem; proof in §4.2). Lean: `lean/BraidKnotOctonion/QPlancherelRowLaw.lean` (`mean_content`, `mean_sq_rows_le`, `prob_row_le`, `mean_sq_cols_le`) and `lean/BraidKnotOctonion/QPlancherelLowerRows.lean` (`sum_lower_transition_le`, `mean_lowerCells_le`). The Lean statement is over any linearly ordered commutative ring in which the {k}_p are units, with the denominators multiplied out; the statement here is the case of the real numbers.",
    },
  ],
});
