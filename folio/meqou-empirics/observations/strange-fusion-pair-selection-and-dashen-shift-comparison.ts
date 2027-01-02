import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strange-fusion-pair-selection-and-dashen-shift-comparison",
  title:
    "Exhaustive fifteen-pair ladder analysis, Dashen sign-reversal evaluation, and parameter-free comparison with $m_{K^\\pm}/m_{\\pi^\\pm}$",
  interprets: "meqou-standard-model:thm:strange-fusion-pair-selection-and-dashen-shift",
  uses: [
    "meqou-standard-model:thm:strange-fusion-pair-selection-and-dashen-shift",
    "meqou-standard-model:rem:meson-mass-splitting",
  ],
  cites: ["dashen1969", "pdg2024", "flag2024"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py",
    witness:
      "computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "eightfold-way",
    "kaon-pion-ratio",
    "dashen-theorem",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-anchored zero-fit comparison remark (`computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `fitted_parameters = 0`, `selected = 'none'`) for Wave-8 `w8a3`: evaluates all 15 non-trivial two-row fusion pairs `1 <= a < b <= 6` and 6 parameter-free Dashen / short-distance electromagnetic arms, locking the epistemic status of `m_K/m_pi` honestly as `Selected` until an `h = 5` ladder observable and a Wedderburn/chiral derivation of the unsubtracted strange-sector short-distance radiative counterterm land.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "All fifteen pairs are listed; (3, 4) was kept because it comes closest and its two rules were found afterwards. Table: computations/standard_model/every-version-quark-seesaw-kaon.witness.json. Note: docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md.",
    },
  ],
});
