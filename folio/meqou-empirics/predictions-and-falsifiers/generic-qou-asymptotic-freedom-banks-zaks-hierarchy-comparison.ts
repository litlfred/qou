import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-qou-asymptotic-freedom-banks-zaks-hierarchy-comparison",
  title:
    "Two-loop Caswell--Jones Banks--Zaks phase diagram across $r_V \\in \\{2, 3, 5, 7\\}$ and non-fitted $\\mathrm{SU}(7)_{\\mathrm{dark}}$ UV-coupling census at 90 dps",
  interprets:
    "meqou-standard-model:thm:generic-qou-asymptotic-freedom-banks-zaks-hierarchy",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/generic_qou_asymptotic_freedom_banks_zaks_hierarchy_probe.py",
    witness:
      "computations/standard_model/generic-qou-asymptotic-freedom-banks-zaks-hierarchy.witness.json",
  },
  uses: [
    "meqou-standard-model:thm:generic-qou-asymptotic-freedom-banks-zaks-hierarchy",
    "rem:photon-twisted-koszul-and-generic-bsm-comparison",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "gross-wilczek1973",
    "politzer1973",
    "caswell1974",
    "jones1974",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "asymptotic-freedom",
    "banks-zaks",
    "conformal-window",
    "beyond-standard-model",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "130/90-dps dual FLINT `arb` + `mpmath` (max relative discrepancy `5.66e-142`) comparison summary for `thm:generic-qou-asymptotic-freedom-banks-zaks-hierarchy`, backed by `computations/standard_model/generic-qou-asymptotic-freedom-banks-zaks-hierarchy.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `f26_verdict = 'OPEN'`). Tabulates the `(r_V, N_g)` confining / Banks--Zaks / Landau phase diagram across `r_V in {2, 3, 5, 7}`, five non-fitted `SU(7)_dark` UV-coupling arms, and the remaining `2.611x` geometric prefactor quarantine.",
    },
  ],
});
