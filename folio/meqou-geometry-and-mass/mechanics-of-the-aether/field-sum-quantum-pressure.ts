import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-sum-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.FieldSumPressure.field_sum_every_item",
    validation: "not_checked",
  },
  title: "The field-sum quantum pressure: finite, causally truncated, and exact under Kron reduction",
  uses: [
    "prop:discrete-quantum-pressure",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kron-groebner-elimination",
    "def:quantum-pressure",
    "prop:aether-shunt-forced",
  ],
  cites: ["doyle-snell1984", "lyons-peres2016", "dorfler-bullo2013", "jones1985"],
  tags: ["quantum-pressure", "fluid-dynamics", "electrical-network", "kron-reduction", "divided-powers", "causal-cone"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.FieldSumPressure.field_sum_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Owner question 2026-12-07 (thread \"Restate quantum pressure and explore the field-sum " +
        "version\"): the quantum pressure at a point as the sum over all particles of their " +
        "attractive and repulsive fields, finite to a given precision on a causally connected " +
        "region, with confinement levels as the cutoffs. All parts are proved sorry-free in " +
        "`QOU/FluidDynamics/FieldSumPressure.lean`: (a) `qp_fieldSum`, " +
        "`qp_fieldSum_of_source_eq_zero`, `qp_fieldSum_bulk`; (b) `rowSum_mul_shunt`, " +
        "`screened_nonneg`, `shunt_mul_abs_le`; (c) `causal_decay`, `causal_truncation`; " +
        "(d) `walk_eq_zero_of_not_reach`, `green_causal`, `heatKernel_mem_span`, " +
        "`heatKernel_mem_ideal`; (e) `block_elimination_with_sources`, `reduced_system`, " +
        "`trace_effCharge`; (f) `schur_pivot_field`, `schur_quadratic_field`, `schur_quadratic_increment`. " +
        "Ring-first (2026-12-11): kernels as functions, block identities in a ring (with involution in (f)); no Matrix, no module of charges; the determinant statement is no longer formalised. " +
        "Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
