import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-strand-gl2-commutant-highest-weight",
  of: "prop:two-strand-gl2-commutant-highest-weight",
  title: "Proof of from highest-weight axioms alone, the commutant of U_q(gl2) on two strands is spanned by the identity and the crossing",
  lean: { ref: "qou:QOU.StandardModel.GaugeCommutantHighestWeight.TwoStrand.sym_scalar" },
  uses: ["prop:two-strand-gl2-commutant-highest-weight"],
});
