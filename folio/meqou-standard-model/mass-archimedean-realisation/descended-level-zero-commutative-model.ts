import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descended-level-zero-commutative-model",
  title: "Descended level zero fails at the unknot in the commutative jet model",
  tags: ["descent", "jet-tower", "refuted-in-model"],
  uses: ["prop:descended-level-zero", "prop:descended-counted-once", "meqou-foundations:prop:jet-prolongation", "meqou-foundations:lem:descent", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Status wording brought in line with prop:descended-level-zero, which is now proved for the regularised traces (Lean QOU.Descent.HabiroTransient.habiro_transients). The remark now says which trace each page uses: here V_N^* is braided too, in the proposition it only gives the multiplicity [N]. The Lean theorem covers the version with the multiplicity [N] only; the term-by-term argument for the version with V_N^* braided is on the page and not formalised. The commutative counterexample needs dim G > 0." },
    { kind: "status", date: "2026-12-07", body: "Dichotomy paragraph added by owner card \"Add dichotomy remark to block\" (2026-12-07 13:49Z, thread \"Fix the mass formula\"). Finite type: Lean QOU.MassTheory.MTower.DescendedLevelZeroFiniteType (no sorry). Regularised reading: computed, probes computations/probes/mtower/m2tr_transient_trace_probe.py and m2tr_perturbative_zeta_probe.py; audit docs/audits/2026-12-07-mtower-m2tr-transient-traces.md. The polynomiality in N is checked by exact interpolation (N <= 16, h^8), not proved." },
    { kind: "note", date: "2026-12-05", body: "qou-m2tr: regularised dim_q A. Lean QOU.Descent.RegularDimension (geometric_pair_sum, constant_has_no_shift_value, regular_dim_zero_iff): shift-invariant geometric parts sum to -1; the regularised sum is 0 iff the constant part is -1/2 = zeta(0). The zeta value is the one choice." },
    { kind: "status", date: "2026-12-04", body: "Added by Carl's card answer \"Add refuted-in-model remark\" (2026-12-04 23:49Z, thread \"Derive premise P and the Verma radial form\"). Argument: audit docs/audits/2026-12-04-mtower-m2-premise-p-descent.md section 6; Lean one-strand case QOU.Descent.Telescope.vacuum_transient_trace. The sector decomposition of A^{⊗k} under a braid is not formalised." },
  ],
});
