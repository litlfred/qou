import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-strand-gl3-commutant-highest-weight",
  title: "From highest-weight axioms alone, the commutant of U_q(gl3) on two strands is spanned by the identity and the crossing",
  lean: { ref: "qou:QOU.StandardModel.GaugeCommutantHighestWeight.TwoStrand3.commutant_eq_span" },
  uses: ["prop:two-strand-gl2-commutant-highest-weight"],
  tags: ["schur-weyl", "commutant", "quantum-group", "gl3"],
  proofs: ["prf:two-strand-gl3-commutant-highest-weight"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers GaugeCommutantHighestWeightGl3 (namespace QOU.StandardModel.GaugeCommutantHighestWeight). Commutative domain with q + q^{-1} nonzero. The axioms are realised on (Fin 3 x Fin 3 -> R) in GaugeCommutantHighestWeightGl3Model. Sorry-free, no measured value." },
  ],
});
