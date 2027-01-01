import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-plancherel-row-column-concentration",
  renamedFrom: ["thm:q-plancherel-row-law"],
  title: "Mean-square concentration and law of large numbers for $q$-Plancherel rows and columns",
  lean: {
    ref: "qou:QOU.QPlancherelRowLaw.row_column_law",
    validation: "leanok",
  },
  uses: ["prop:q-plancherel-measure-conjugation-identities"],
  proofs: ["prf:q-plancherel-row-column-concentration"],
  cites: ["feray-meliot2012"],
  tags: ["q-plancherel", "concentration", "law-of-large-numbers", "partition"],
});
