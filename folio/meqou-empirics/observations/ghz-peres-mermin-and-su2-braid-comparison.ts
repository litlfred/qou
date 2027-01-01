import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ghz-peres-mermin-and-su2-braid-comparison",
  title:
    "85-dps GHZ nonlocality, Peres--Mermin contextuality, and $\\mathrm{SU}(2)$ braiding certification against photon and trapped-ion experiments",
  interprets: "meqou-foundations:thm:ghz-peres-mermin-and-su2-braid",
  uses: [
    "meqou-foundations:thm:ghz-peres-mermin-and-su2-braid",
    "meqou-foundations:rem:observation-braid",
  ],
  cites: [
    "kauffman-lomonaco-2007",
    "kauffman-lomonaco-2016",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/ghz_mermin_peres_contextuality_and_braid_probe.py",
    witness: [
      "computations/standard_model/ghz-mermin-peres-contextuality-and-su2-braid.witness.json",
    ],
  },
  tags: [
    "ghz",
    "peres-mermin",
    "contextuality",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/ghz-mermin-peres-contextuality-and-su2-braid.witness.json` (`q0Anchor = 'independent'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, 128-dps FLINT vs 120-dps mpmath across 31 certified quantities output at 85 dps, max cross-engine rel err `2.856e-120`, 14 SymPy exact zero-defect identities, Pan et al. 2000 3-photon GHZ, integrated chip 2024, and Kirchmair et al. 2009 trapped-ion Peres-Mermin benchmarks).",
    },
  ],
});
