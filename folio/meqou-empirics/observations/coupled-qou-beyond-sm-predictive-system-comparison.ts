import { remark } from "../../schema/builders";

export default remark({
  label: "rem:coupled-qou-beyond-sm-predictive-system-comparison",
  title:
    "Empirical comparison: coupled three-stage beyond-Standard-Model electroweak, quark, and neutrino running and opposite-sign neutral-atomic $Q_{\\beta^-}$ and $Q_\\alpha$ electron rearrangement shifts",
  interprets: "meqou-standard-model:thm:coupled-qou-beyond-sm-predictive-system",
  uses: [
    "meqou-standard-model:thm:coupled-qou-beyond-sm-predictive-system",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "georgi-quinn-weinberg1974",
    "pendleton-ross1981",
    "chetyrkin-kniehl-steinhauser1997",
    "antusch-drees-kersten-lindner-ratz2001",
    "froman1957",
    "pdg2024",
    "esteban-nufit2024",
    "ame2020",
    "nubase2020",
    "thomas1927-tf",
    "ame2020tables",
    "chetyrkin1997-mass",
    "vermaseren-larin-vanritbergen1997",
    "scott1952",
    "schwinger1981",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py",
    witness: "computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "benchmarks",
    "weinberg-angle",
    "bottom-quark-mass",
    "neutrino-masses",
    "beta-decay",
    "alpha-decay",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): the nuclear tables behind the alpha-decay comparison count the deformation energy as the proved cost, and a nucleus keeps the sphere whenever deforming costs more than it gains. The numbers in the notes below are from before this change; the witness holds the current ones, and lists under `conditions_reported_not_required` the former pass conditions that are now only reported." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 22:48Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\" on \"Record k_H as a free named integer instead of selected k_H = 2?\"; consequence on the card: \"The register lists k_H as a free named integer between 1 and k_R, with the no-go noted. The 1.691 TeV rung becomes one display row, not a selection.\" Basis: the preregistered K1-kH no-go of 2026-12-26, summarised in rem:second-doublet-rung-not-fixed. Wording only: no number, label or Lean statement changed. The k_H = 2 entry is one display row of the scan, not a selection. Former wording: \"($M_{H_2} \\approx 1.691\\;\\mathrm{TeV}$; the :refterm[selected]{#estimate-status-selected} rung, chosen against the $\\overline{m}_b(\\overline{m}_b)$ comparison and not derived)\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\" on \"How should the paper treat the heavy second doublet H₂?\". Basis: docs/audits/2026-12-26-h2-second-doublet.md (H₂ = the H₃(q) (2,1)-hook idempotent, Lean QOU.StandardModel.Sm36HookIdempotent row28_hook; no carrier word; k_H = 2 selected against data, as in docs/audits/2026-12-17-stage-t2-fit-audit.md). Wording only: no number, statement, label or Lean changed. The k_H = 0 endpoint is now labelled a scan point with two doublets at M_Z, outside the one-doublet electroweak sector, not claimed; the k_H = 2 rung (M_{H₂} ≈ 1.691 TeV) is labelled selected against the m̄_b(m̄_b) comparison, not derived. This qualifies the \"selected = 'none'\" of the note below: the witness fits no parameter, but the rung reported as the headline was chosen against data. Former wording: \"alongside the $k_H = 0$ pure two-doublet endpoint $\\sin^2\\theta_W\" and \"at $k_H = 2$ ($M_{H_2} \\approx 1.691\\;\\mathrm{TeV}$),\"." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit coupled comparisons (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) certified in `computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json` against PDG 2024, NuFIT-6.0, AME2020, and NUBASE2020.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Higgs stability-triviality and 2-loop RG metastability integration (PR #22123; 130-dps dual-engine 2-loop SM RG witness, 2.57e-9 RK4 step convergence, fake_retirements = 0): proves 4.7-decade instability collapse across r_V in {2, 3, 5, 7}, triviality ceiling 143.4 GeV at M_Pl, and QOU 2-loop near-critical metastability mu_inst = 10^{10.549} GeV, lambda(M_Pl) = -0.010763, S_E = 2377.29, tau_vac = 10^{+794.9} tau_univ with F4 UV boundary quarantined.",
    },
  ],
});
