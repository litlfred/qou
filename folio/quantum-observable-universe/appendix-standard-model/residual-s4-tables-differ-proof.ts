import { proof } from "../../schema/builders";

export default proof({
  label: "prf:residual-s4-tables-differ",
  of: "prop:residual-s4-tables-differ",
  title: "Proof of residual symmetry in S4 does not select tribimaximal mixing: four residual pairs give four different tables of moduli",
  lean: { ref: "qou:QOU.StandardModel.FlavourResidualS4.table_bimaximal" },
  uses: ["prop:residual-s4-tables-differ"],
});
