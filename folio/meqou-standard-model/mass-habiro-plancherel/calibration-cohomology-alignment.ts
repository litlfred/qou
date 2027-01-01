import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:calibration-cohomology-alignment",
  proofs: ["prf:calibration-cohomology-alignment-sketch"],
  title: "$\\mathrm{Cal}_e$ and $\\mathrm{Cal}_q$ are the scale and period of the Hodge data on $H^1(\\mathrm{Bring})$",
  uses: [
    "thm:equivariant-hodge-moduli-three-parameters",
    "def:equivariant-polarised-hodge-datum",
    "prop:sl2-prolongation-recurrence",
    "prop:electron-period-base",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "General QOU calibration-count theorem (Direct Owner Request #79): resolved the 2 + 1 = 3 calibration decomposition via N_cal(QOU) = (1 + m_irr) + k_conf^(light-quark) in QOU.StandardModel.GeneralQouCalibrationCountBridge (fixed-real-structure Hodge moduli = 2 for m_irr = 1 on Bring, plus 1 orthogonal Vol(Hopf) = 0 QCD cusp).",
      see: "docs/audits/2026-12-30-general-qou-calibration-count-theorem.md",
    },
    {
      kind: "status",
      date: "2026-11-29",
      body: "**Restated (owner delegated the choice to the recommended option, 2026-11-29).** The count is now a theorem, `thm:equivariant-hodge-moduli-three-parameters`, with sorry-free Lean. The parameters are a scale and the two coordinates of one period; the meson scale is not among them. What stays conjectural is the identification of CAL-1 with the scale and CAL-2 with the period.",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "**Demoted from `prop:calibration-cohomology-alignment` (owner choice, 2026-11-20; bean qou-tm3c).** The Lean sibling did not formalise the claim. `calibrations_eq_cohomology` took the three equalities $\\mathrm{CAL}_i = (\\text{datum})_i$ as structure fields and rewrote with them, and `cohomology_data_count` was `2 + 1 = 3 := rfl`. Neither says anything about Bring's curve. The sibling was removed rather than kept as a placeholder. A faithful statement needs the polarised Hodge structure of $H^1(\\mathrm{Bring})$ and its $S_5$-isotypic decomposition, which Mathlib does not provide.",
    },
  ],
});
