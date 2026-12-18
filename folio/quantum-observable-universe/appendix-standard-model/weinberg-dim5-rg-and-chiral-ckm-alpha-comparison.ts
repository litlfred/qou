import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weinberg-dim5-rg-and-chiral-ckm-alpha-comparison",
  title:
    "Zero-fit one-loop dimension-five Weinberg-operator seesaw transport, Weinberg--Dashen--Kaplan--Manohar chiral $m_u / m_d$ extraction, and CKM unitarity-triangle $\\alpha$ comparison",
  interprets: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  uses: [
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "def:three-calibration-discipline",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-rg-and-strange-meson-channel",
    "thm:nearest-neighbor-complex-cayley-su3",
    "thm:higgs-plancherel-and-spectral-quartic",
  ],
  cites: [
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
    "dashen1969",
    "weinberg1977-quark-masses",
    "gasser-leutwyler1982",
    "kaplan-manohar1986",
    "edge1978",
    "codata2022",
    "pdg2024",
    "leutwyler1996-ratios",
    "osipov2024-cubic",
    "basak-milc2019-em",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py",
    witness: [
      "computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "appendix",
    "standard-model",
    "weinberg-operator",
    "renormalization-group",
    "chiral-perturbation-theory",
    "ckm",
    "unitarity-triangle",
    "strong-cp",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned comparison remark for `thm:weinberg-dim5-rg-and-chiral-ckm-alpha`, backed by `QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean` (Stage `T2`, `0` `sorry`) and `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` (bean `qou-w7a3`). Zero fitted parameters (`selected = none` across all seesaw RG, chiral `m_u / m_d`, and CKM holonomy arms).",
    },
  ],
});
