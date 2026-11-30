import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-radial-trace-log",
  title: "The tower term as a symmetric Jackson integral and a Verma-module trace-log",
  lean: { ref: "qou:QOU.MTowerF10.towerSum_symm_qdiff", validation: "validated" },
  uses: ["prop:mtower-q-base"],
  tags: ["mass-tower","verma-module","q-dilogarithm","jackson-integral"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "PROVED, conditional only on the symmetric (bar-invariant) $q$-integer $[n]_q$, the corpus convention. Owner, 2026-11-30 (relayed by the lead): \"f10 is done, so the radial-trace conjecture becomes a proposition: proved, conditional on the symmetric [n]_q. The remaining open part is why the categorical definition picks M(−ρ).\" The open part is conj:mtower-verma-origin. Lean: `QOU/MassTheory/MTower/SuqHaar.lean` (front F10: `towerSum_symm_qdiff`, `symm_coeff_forced`, `midpoint_weight`, `verma_qdim_hasSum`, `dot_action_fixed_iff`, `no_qWeyl_of_character`); uniqueness and the refuted readings: `computations/probes/mtower/f11_consistency_audit.lean` (`symJackson_unique`, `haar_coeff`, `plainJackson_term`; probe file, front F11 active). Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
  ],
});
