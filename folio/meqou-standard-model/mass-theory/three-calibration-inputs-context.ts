import { remark } from "../../schema/builders";

export default remark({
  label: "rem:three-calibration-inputs-context",
  title:
    "Calibration observables, allowed/forbidden substitutions, and cohomological alignment",
  interprets: "conj:three-calibration-inputs",
  tags: [
    "calibration",
    "mass",
    "prediction",
    "falsifiability",
    "wedderburn",
    "substrate-parameter",
  ],
  uses: [
    "conj:three-calibration-inputs",
    "meqou-foundations:prop:hecke-three-strand-wedderburn",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "General QOU calibration-count theorem (Direct Owner Request #79): added N_cal(QOU) = 2 + k_conf^(light-quark) + (m_irr - 1) formula, single-Cal_q Koszul sector lock across (V, W, W*), and SM/BSM benchmark table backed by QOU.StandardModel.GeneralQouCalibrationCountBridge.",
      see: "docs/audits/2026-12-30-general-qou-calibration-count-theorem.md",
    },
  ],
});
