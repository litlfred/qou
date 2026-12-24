import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:nucleon-nf-observability",
  label: "rem:beta-decay-energy-scale",
  title:
    "Energy scale of the Hecke normal form: from dimensionless debt to MeV",
  tags: [
    "beta-decay",
    "energy-scale",
    "normalization",
    "decay-energy",
    "leptonic-debt",
    "color-tube",
    "hecke-algebra",
    "computational-witness",
  ],
  uses: [
    "rem:nucleon-nf-observability",
    "prop:beta-decay-transfer-matrix",
    "rem:energy-scale-planck",
    "prop:deuteron-binding-dressing-proton-net",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Reconciled epistemic status for bean `qou-b7w0`: aligned `E_0^{(N=0)}` and `E_0^{full}` with `rem:energy-scale-planck` (`QOU.Transcendental.Observations.E0ScaleChart`, `QOU.Observations.E0BraidClassUnit`, and Stage-T2 `QOU.BraidsAndKnots.FibreRankTwoAndE0Closure`) as candidate backup scales under Convention U-1 (`m_e / f`) built from `(m_e, q_0)` with zero fourth calibration input, removing the stale 'Derived energy scale' headings.",
    },
  ],
  computation: {
    engine: "sympy",
    script: "computations/q_beta_form_a_n1_extension.py",
    witness: [
      "computations/q-beta-form-a-n1-extension.witness.json",
      "computations/confinement-operator-selection.witness.json",
    ],
    status: "experimental",
  },
});
