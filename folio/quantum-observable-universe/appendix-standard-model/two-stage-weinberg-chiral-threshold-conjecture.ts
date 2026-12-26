import { identification } from "../../schema/builders";

export default identification({
  label: "ident:two-stage-weinberg-chiral-threshold-rg",
  title:
    "Two-stage Left--Right braided parity threshold identification $(M_R(q_0), M_U(q_0))$ and fixed-$\\mathcal{F}t$ bottle-vs-beam free-neutron lifetime $\\tau_n^\\star(q_0)$ assignment",
  lean: {
    ref: "qou:QOU.StandardModel.TwoStageWeinbergThresholdRG.TwoStageWeinbergThresholdRGClass",
  },
  uses: [
    "prop:btest-weinberg-unification-scale-free",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "conj:alpha-em-two-loop-bloch-schwinger",
    "ident:electroweak-vev-fixed-point",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
    "senjanovic-mohapatra1975",
    "mohapatra-senjanovic1980",
    "yue-dewey-gilliam2013",
    "gonzalez-ucntau2021",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py",
    witness:
      "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "left-right-symmetry",
    "neutron-lifetime",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w5e5: packages the zero-instance hypothesis class `QOU.StandardModel.TwoStageWeinbergThresholdRG.TwoStageWeinbergThresholdRGClass` (constructive integer consistency `twoStageWeinbergThresholdRG_consistent` over `ℤ`, `selected = none`) in `QOU/StandardModel/TwoStageWeinbergThresholdRG.lean` and 85-dps witness `computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Bean qou-mr0u: the four single-period candidates are excluded at one loop if colour joins at M_U. Proved over an ordered commutative ring in `QOU/StandardModel/ThresholdPeriodBound.lean` (`colour_period_identity`, `period_lower_bound`, `period_excluded`; slopes `sm_colour_slope`, `lr_colour_slope`); numbers in `computations/standard_model/unification-period-lower-bound.witness.json`. Owner card 2026-12-26 \"Yes, also update the paper\". Audit `docs/audits/2026-12-26-unification-period-lower-bound.md`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Follow-up to bean qou-mr0u: the bound also covers a Pati-Salam stage for the listed contents (slopes `ps_colour_slope_reduction`, `ps_colour_slope` in `QOU/StandardModel/ThresholdPeriodBound.lean`; `patiSalam_scale_fixed` for direct breaking). Owner card 2026-12-26 \"Yes, Lean, audit and paper remark\". Audit `docs/audits/2026-12-26-pati-salam-stage.md`.",
    },
  ],
});
