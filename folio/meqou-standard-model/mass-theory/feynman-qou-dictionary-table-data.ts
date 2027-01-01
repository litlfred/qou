import { table } from "../../schema/builders";
export default table({
  label: "tbl:feynman-qou-dictionary-table-data",
  title: "Dictionary between Feynman path-integral functionals and categorical Hecke–Markov traces",
  uses: [
    "meqou-foundations:lem:feynman-eigenbasis-decomposition",
    "meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse",
    "rem:feynman-qou-dictionary",
  ],
  tags: ["extracted-table"],
});
