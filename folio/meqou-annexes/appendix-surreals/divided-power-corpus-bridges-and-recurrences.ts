import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:divided-power-corpus-bridges-and-recurrences",
  title:
    "Divided-power bridges for binding involutions, Mayer--Ursell cluster " +
    "cumulants, torsion series, and Habiro heat-kernel jets over a commutative ring",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "constructivist",
    "generating-functions",
  ],
  lean: {
    ref: "qou:QOU.Core.DividedPowerCorpusBridgesAndRecurrences.divided_power_corpus_bridges_and_recurrences",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:dp-cluster-and-recurrence-bridges", 
    "thm:divided-power-generating-functions",
    "thm:divided-power-exp-log",
  ],
  cites: ["berthelot1974", "habiro2008"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Discharges DP-4 (qou-xd62), DP-5 (qou-n730), and the monograph exposition of qou-u1xy under unified milestone qou-ifwe. " +
        "Lean (0 sorry, axioms propext, Classical.choice, Quot.sound): " +
        "QCalculus/QDifferenceConfluentObstruction.lean (dp_normalized_classical_kernel, dp_period_carrier_strip, dp_involution_series_ode), " +
        "QOU/MassTheory/KeystoneBridgeC1Binding.lean (involution_eq_involutionNumber, keystone_bridge_binding_dp_kernel, keystone_bridge_involution_ode), " +
        "QCalculus/BindingQGaussianHabiro.lean (qGaussian_classical_dp_exponent_and_involution_ode), " +
        "QOU/Nuclear/SecondOrderGPMTCabledAlphaAndCarbon12.lean (ursellClusterSeq_eq_binConv, ursellClusterSeq_moment_cumulant_ode), " +
        "QOU/MassTheory/GeneralKGPMTGeneratingFunctionAndPadeResummation.lean (hasseSchmidt_taylor_coeff_zero_one_two_commring, sGPMT_dpSeries_eq_exp_mul, zGPMT_dpSeries_ode_and_screened_through_eight), " +
        "QOU/Core/GaroufalidisZagierTorsionDenominators.lean (garoufalidisMomentSeq_moment_cumulant_ode, garoufalidisMomentSeq_eq_garoufalidisExpCoeff, garoufalidis_den_dvd_1925), " +
        "and QCalculus/QHeatKernelHabiroExpansion.lean (dp_heatKernel_exp_ode, dp_heatKernel_quadratic_jet_remainder, dp_heatKernel_cubic_jet_remainder).",
    },
  ],
});
