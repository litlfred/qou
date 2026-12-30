import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equivariant-hodge-moduli-calibration-reading",
  title: "The three-parameter count and the calibrations",
  interprets: "thm:equivariant-hodge-moduli-three-parameters",
  uses: ["thm:equivariant-hodge-moduli-three-parameters", "conj:calibration-cohomology-alignment"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "General QOU calibration-count theorem (Direct Owner Request #79): proved N_cal(QOU) = 2 + k_conf^(light-quark) + (m_irr - 1), strict confining minimum N_cal = 3 iff k_conf = 1 and m_irr = 1 (SM + Bring), pure-YM SU(7)_dark invariance (+0), and BSM +1 increments in QOU.StandardModel.GeneralQouCalibrationCountBridge.",
      see: "docs/audits/2026-12-30-general-qou-calibration-count-theorem.md",
    },
  ],
});
