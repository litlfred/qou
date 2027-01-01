import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-qou-flavor-yukawa-fcnc-and-jarlskog-comparison",
  title:
    "Generic $(N_g, N_H)$ flavor-parameter grid, PDG 2024 Jarlskog suppression scale, and multi-Higgs FCNC lower bounds at 85 dps",
  interprets:
    "meqou-standard-model:thm:generic-qou-flavor-yukawa-fcnc-and-jarlskog",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/generic_qou_flavor_yukawa_exhaustion_fcnc_probe.py",
    witness:
      "computations/standard_model/generic-qou-flavor-yukawa-exhaustion-fcnc.witness.json",
  },
  uses: [
    "meqou-standard-model:thm:generic-qou-flavor-yukawa-fcnc-and-jarlskog",
    "rem:weinberg-dim5-rg-and-chiral-ckm-alpha-comparison",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "jarlskog1985",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "flavor-physics",
    "yukawa-couplings",
    "fcnc",
    "jarlskog-invariant",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "130-dps FLINT `arb` + 120-dps `mpmath` + exact SymPy (85-dps output, max dual-engine discrepancy `2.85e-116`) comparison summary for `thm:generic-qou-flavor-yukawa-fcnc-and-jarlskog`, backed by `computations/standard_model/generic-qou-flavor-yukawa-exhaustion-fcnc.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`). Records the `(N_g, N_H)` flavor parameter table (`N_g=1..5`, `N_H=1..3`), PDG 2024 Jarlskog invariant, `O(1)` and Cheng--Sher 2HDM FCNC bounds, and honest preservation of downstream F-table rows `F3`, `F9`, `F10`.",
    },
  ],
});
