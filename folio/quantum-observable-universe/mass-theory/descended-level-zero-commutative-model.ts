import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descended-level-zero-commutative-model",
  title: "Descended level zero fails at the unknot in the commutative jet model",
  tags: ["descent", "jet-tower", "refuted-in-model"],
  uses: ["conj:descended-level-zero", "prop:descended-counted-once", "prop:jet-prolongation", "lem:descent"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Dichotomy paragraph added by owner card \"Add dichotomy remark to block\" (2026-12-07 13:49Z, thread \"Fix the mass formula\"). Finite type: Lean QOU.MassTheory.MTower.DescendedLevelZeroFiniteType (no sorry). Regularised reading: computed, probes computations/probes/mtower/m2tr_transient_trace_probe.py and m2tr_perturbative_zeta_probe.py; audit docs/audits/2026-12-07-mtower-m2tr-transient-traces.md. The polynomiality in N is checked by exact interpolation (N <= 16, h^8), not proved." },
    { kind: "note", date: "2026-12-05", body: "qou-m2tr: regularised dim_q A. Lean QOU.Descent.RegularDimension (geometric_pair_sum, constant_has_no_shift_value, regular_dim_zero_iff): shift-invariant geometric parts sum to -1; the regularised sum is 0 iff the constant part is -1/2 = zeta(0). The zeta value is the one choice." },
    { kind: "status", date: "2026-12-04", body: "Added by Carl's card answer \"Add refuted-in-model remark\" (2026-12-04 23:49Z, thread \"Derive premise P and the Verma radial form\"). Argument: audit docs/audits/2026-12-04-mtower-m2-premise-p-descent.md section 6; Lean one-strand case QOU.Descent.Telescope.vacuum_transient_trace. The sector decomposition of A^{⊗k} under a braid is not formalised." },
  ],
});
