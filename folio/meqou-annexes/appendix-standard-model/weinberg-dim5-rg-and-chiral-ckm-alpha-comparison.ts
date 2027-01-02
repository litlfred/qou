import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weinberg-dim5-rg-and-chiral-ckm-alpha-comparison",
  title:
    "Zero-fit one-loop dimension-five Weinberg-operator seesaw transport, Weinberg--Dashen--Kaplan--Manohar chiral $m_u / m_d$ extraction, and CKM unitarity-triangle $\\alpha$ comparison",
  interprets: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  uses: [
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "meqou-standard-model:def:three-calibration-discipline",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-rg-and-strange-meson-channel",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic",
    "prop:strange-ratio-from-kaon-pion-core",
    "meqou-foundations:prop:cleared-algebraic-ellipse-chain",
    "meqou-foundations:prop:cleared-skew-cayley-unitarity",
  ],
  cites: [
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
    "dashen1969",
    "weinberg1977-quark-masses",
    "kaplan-manohar1986",
    "edge1978",
    "codata2022",
    "pdg2024",
    "leutwyler1996-ratios",
    "osipov2024-cubic",
    "basak-milc2019-em",
    "leutwyler2009-light-quark-masses",
    "esteban-nufit2024",
    "gasser-leutwyler-1985",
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
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG (15:43Z 2026-12-18), verbatim \"Replace with derived m_s\": the ellipse arm's ratio S = 3[3]_{q_0}^2 = 27.789 (postulate, retired) is replaced by S = 2[3]_{q_0}[4]_{q_0} - 1 = 24.0173 from prop:strange-ratio-from-kaon-pion-core (LO GMOR + N40). Direct substitution in the producer (`s_nlo_qou`); witness regenerated. Changed values, ellipse arm: m_u/m_d 0.46103 (-0.23 sigma) -> 0.56818 (+1.68 sigma), m_s/m_d 20.2997 -> 18.8317, m_u(2 GeV) 1.8692 -> 2.3036 MeV, theta12_u 0.041563 -> 0.046141; CKM Georgi-Jarlskog + Kaplan-Manohar Bring arm: |V_ub| 0.003400 -> 0.003496, J_CP 2.339e-5 -> 2.414e-5, alpha 84.193 -> 83.556 deg. The other three eps_EM arms are unchanged. The new S is a leading-order meson-scheme ratio inserted into the NLO ellipse; that scheme mismatch is stated in the text.",
    },
  ],
});
