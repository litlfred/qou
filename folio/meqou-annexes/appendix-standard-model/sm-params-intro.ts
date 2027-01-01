import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-params-intro",
  title: "The 26 parameters of the Standard Model",
  uses: [
    "meqou-foundations:tbl:intro-sm-26-parameters",
    "meqou-standard-model:def:three-calibration-discipline",
    "prose:sm-intro",
    "meqou-foundations:prop:transcription-fibre-rank-two",
    "prop:even-strand-generation",
    "prop:neutral-lepton-fixes-charges",
    "meqou-standard-model:prop:koide-fibre-generation-weight",
    "meqou-standard-model:thm:type-b-muon-equipartition-discharge",
    "meqou-standard-model:prop:cottingham-inelastic-breit-darwin",
    "meqou-standard-model:thm:electroweak-unitarity-triangle-and-weinberg-rg",
    "prop:exact-two-loop-qcd-upward-compression",
    "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "ident:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:strange-ratio-from-kaon-pion-core",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "esteban-nufit2024",
    "weinberg1977-quark-masses",
    "kaplan-manohar1986",
    "antusch-drees-kersten-lindner-ratz2001",
  ],
  tags: ["appendix", "standard-model", "lagrangian", "parameters", "epistemic-status"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Unified Wave 5–7 Standard Model 27-operator / 26-parameter rollup synced with `tbl:intro-sm-26-parameters`: Stage-`T2` modules `QOU.StandardModel.TypeBMuonEquipartitionDischarge` + `QOU.StandardModel.PostLandingSmClassDischarges` (discharging proton-calibrated Type-B $m_\\mu = 105.65837539\\;\\mathrm{MeV}$, `-1.0250 ppb`, `-0.0471σ` to `[Derived]`), `QOU.StandardModel.TwoStageWeinbergChiralThreshold` (`weinberg-two-stage-chiral-threshold.witness.json`, $\\sin^2\\theta_W(M_Z) = 0.231142$, `-336 ppm`), `QOU.StandardModel.StrongCpNearestNeighborSu3` (`strong-cp-su3-audit.witness.json`, $\\bar\\theta_{\\mathrm{tree}} = 0$, $3$-loop $|\\delta\\bar\\theta_{\\mathrm{loop}}| = 2.25\\times 10^{-16} \\ll 10^{-10}$), `QOU.StandardModel.UpwardQcdRunningCompression` (`strong-coupling-upward-rg-audit.witness.json`, $\\alpha_s(M_Z) = 0.11500\\text{--}0.11673$, midpoint `0.11586`, `-1.81%`, $\\alpha_s(m_\\tau) = 0.3149$ (pure-$q_0$ thresholds, owner card 2026-12-25)), `QOU.StandardModel.HiggsPlancherelAndSpectralQuartic` (`higgs-quartic-plancherel-rg.witness.json`, $m_H = 124.9034\\text{--}125.2474\\;\\mathrm{GeV}$, `+0.43σ`), `QOU.StandardModel.HeavyQuarkPendletonRossGeorgiJarlskog` (`heavy-quark-unification-rg.witness.json`, $m_t^{\\mathrm{pole}} = 172.5135\\;\\mathrm{GeV}$ `-0.0327%`, $\\overline{m}_c = 1.2757\\;\\mathrm{GeV}$ `+0.213%`, $\\overline{m}_b = 4.0966\\;\\mathrm{GeV}$ `-2.07%`, $\\overline{m}_s(2\\;\\mathrm{GeV}) = 95.84\\;\\mathrm{MeV}$ `+2.50%`), `QOU.StandardModel.ComplexSkewCayleyFullCkmJarlskog` (`ckm-full-3gen-jarlskog.witness.json`, $|V_{ub}| = 0.003425$ `-3.41σ`, $|V_{cb}| = 0.04190$ `+0.09σ`, $\\delta_{\\mathrm{CKM}} = 64.18^\\circ$ `-0.94σ`, $J_{\\mathrm{CP}} = 2.833\\times 10^{-5}$ `-1.65σ`; one framing, the unframed arm, for all four (owner card 2026-12-25)), `QOU.StandardModel.BringA4SeesawAndPmns` (`seesaw-pmns-weinberg-lock.witness.json`, $\\sqrt{\\Delta m_{31}^2} = 0.05053\\;\\mathrm{eV}$ `+0.803%`, $\\theta_{13} = 8.4835^\\circ$ `-0.36σ`, $\\sin^2\\theta_{12} = 0.2978$ `-0.85σ`), and `QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio` (`weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`, chiral $m_u/m_d = 0.47792$ `+0.070σ` / `0.46103` `-0.23σ`, Bring-$\\mathbb{Z}_5$ CKM $\\alpha = 84.30^\\circ\\text{--}84.60^\\circ$ `-0.19σ` to `-0.13σ`, closed-form 1-loop dim-5 Weinberg RG $\\kappa_3(M_Z)/\\kappa_3(M_R) = 0.733\\text{--}0.757$). `selected = \"none\"` across all candidate arms.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG (15:43Z 2026-12-18), verbatim \"Replace with derived m_s\": the ellipse arm now uses the derived m_s/m-hat = 2[3]_{q_0}[4]_{q_0} - 1 (prop:strange-ratio-from-kaon-pion-core) in place of the retired postulate 3[3]_{q_0}^2; its m_u/m_d moves from 0.46103 (-0.23 sigma) to 0.56818 (+1.68 sigma) and the m_u(2 GeV) span from 1.87-1.94 to 1.94-2.30 MeV.",
    },
  ],
});
