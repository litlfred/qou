import { proof } from "../../schema/builders";

export default proof({
  label: "prf:residual-s4-tribimaximal-table",
  of: "prop:residual-s4-tribimaximal-table",
  title: "Proof of in the cube group S4, the residual pair of a three-fold rotation and the Klein group of a face half-turn and an edge half-turn gives tribimaximal moduli",
  lean: { ref: "qou:QOU.StandardModel.FlavourResidualS4.T_PT" },
  uses: ["prop:residual-s4-tribimaximal-table"],
});
