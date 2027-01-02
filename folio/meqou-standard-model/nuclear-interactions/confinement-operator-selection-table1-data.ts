import { table } from "../../schema/builders";
export default table({
  label: "tbl:confinement-operator-selection-table1-data",
  title: "Proton character channels, Markov traces, and demand counts across candidate confinement operators",
  uses: ["meqou-geometry-and-mass:prop:confinement-operator-selection"],
  tags: ["extracted-table"],
  computation: {
    engine: "python",
    script: "computations/confinement-operator-selection.py",
    witness: "computations/confinement-operator-selection.witness.json",
    status: "experimental",
  },
});
