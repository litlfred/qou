import { identification } from "../../schema/builders";

export default identification({
  label: "ident:two-stage-weinberg-chiral-threshold-rg",
  title:
    "Two-stage Left--Right braided parity threshold identification $(M_R(q_0), M_U(q_0))$ and fixed-$\\mathcal{F}t$ bottle-vs-beam free-neutron lifetime $\\tau_n^\\star(q_0)$ assignment",
  lean: {
    ref: "qou:QOU.StandardModel.TwoStageWeinbergThreeStageRG.ThreeStageWeinbergThresholdRGClass",
  },
  uses: [
    "meqou-foundations:prop:two-stage-split-norm-ratio-scale-free",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-empirics:conj:alpha-em-two-loop-bloch-schwinger",
    "meqou-empirics:ident:electroweak-vev-fixed-point",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
    "senjanovic-mohapatra1975",
    "mohapatra-senjanovic1980",
    "yue-dewey-gilliam2013",
    "gonzalez-ucntau2021",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py",
    witness:
      "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "left-right-symmetry",
    "neutron-lifetime",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w5e5: packages the zero-instance hypothesis class `QOU.StandardModel.TwoStageWeinbergThresholdRG.TwoStageWeinbergThresholdRGClass` (constructive integer consistency `twoStageWeinbergThresholdRG_consistent` over `ℤ`, `selected = none`) in `QOU/StandardModel/TwoStageWeinbergThresholdRG.lean` and 85-dps witness `computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Bean qou-mr0u: the four single-period candidates are excluded at one loop if colour joins at M_U. Proved over an ordered commutative ring in `QOU/StandardModel/ThresholdPeriodBound.lean` (`colour_period_identity`, `period_lower_bound`, `period_excluded`; slopes `sm_colour_slope`, `lr_colour_slope`); numbers in `computations/standard_model/unification-period-lower-bound.witness.json`. Owner card 2026-12-26 \"Yes, also update the paper\". Audit `docs/audits/2026-12-26-unification-period-lower-bound.md`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner tap (Carl, 2026-12-26 21:41:59Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMLfpqu8mWkiRDD9891qEM2F), verbatim option \"Recompute with three stages\" on \"Fix the two-stage Weinberg blocks that run two Higgs doublets down to M_Z how?\"; consequence text: \"Run two doublets only above M_H₂ and one below; the headline sin²θ_W and α_s from that run get a new preregistered witness, and the numbers move.\" Preregistration computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md; producer weinberg_two_stage_chiral_threshold_probe.py --stages 3; witness computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json (key triplet_seesaw_three_stage_kH2); Lean QOU/StandardModel/TwoStageWeinbergThreeStageRG.lean (three_stage_coupling_triangle_shift_law, three_stage_triangle_two_doublets_above_MH2, three_stage_vs_two_stage_triangle_shift). M_H2 = M_Z(q0^2-1)^{-2} ≈ 1690.98 GeV is the SELECTED rung k_H = 2. The two-stage witness is kept as the k_H = 0 configuration (N_H = 2 down to M_Z). Old wording of item 1: \"while infrared running from $M_R(q)$ to $M_Z(q)$ carries the two-channel $(2,1)$-hook Higgs doublet ($N_H = 2$), shifting the minimal-SM coupling triangle by ... - 1320(N_H - 1)t_{IR} < 0\". Old numbers (two-stage, N_H = 2 to M_Z, key triplet_seesaw_NH2_k14_to_Lambda_EWB): one-loop sin^2 theta_W(M_Z) 0.231142 (-0.0336%), two-loop LL alpha_s(M_Z) 0.11617 (-1.55%); span 0.2249-0.2444 over the 16 rows with N_{H,IR} = 2 of 96. New (three-stage): 0.230992 (-0.0988%), 0.11540 (-2.20%); span 0.2247-0.2443 over the 16 triplet-seesaw rows of 48.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "QA fix after the independent review of PR 20190 (narrative-Lean disagreement on item 1): lean.ref moved from the two-stage class `TwoStageWeinbergThresholdRGClass` (one infrared stage) to the three-stage zero-instance class `QOU.StandardModel.TwoStageWeinbergThreeStageRG.ThreeStageWeinbergThresholdRGClass` (UV Left-Right on [M_R, M_U], N_H,mid on [M_H2, M_R], N_H,IR on [M_Z, M_H2]). Consequences `threeStageWeinbergThresholdRG_consequences` (GQW identity, triangle law, 218 invA3 relation, neutron-rate relation) and `threeStageWeinbergThresholdRG_two_doublets_above_MH2` (Higgs term -1320 t_mid, via `three_stage_triangle_two_doublets_above_MH2`); non-vacuity `threeStageWeinbergThresholdRG_consistent` over ℤ. The two-stage class is unchanged and is the k_H = 0 configuration.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Follow-up to bean qou-mr0u: the bound also covers a Pati-Salam stage for the listed contents (slopes `ps_colour_slope_reduction`, `ps_colour_slope` in `QOU/StandardModel/ThresholdPeriodBound.lean`; `patiSalam_scale_fixed` for direct breaking). Owner card 2026-12-26 \"Yes, Lean, audit and paper remark\". Audit `docs/audits/2026-12-26-pati-salam-stage.md`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner tap (Carl, 2026-12-26 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\": k_H is a free named integer scanned over 1..k_R; the 1.691 TeV rung (k_H = 2) is only a display row. Preregistration Amendment 1 in computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md; producer --kH-scan; witness key data.three_stage_chiral_threshold_running.kH_scan.pairs.triplet_seesaw_three_stage_kH_scan (k_H = 1..14 at (k_R = 14, Lambda_EWB)): one-loop sin^2 theta_W(M_Z) 0.230087-0.231067, two-loop LL alpha_s(M_Z) 0.11081-0.11579; k_H = 14 is the one-doublet run, k_H = 0 the two-stage N_H = 2 run (code checks S1-S2). Old wording of item 1: \"down to $M_{H_2}(q) = M_Z(q)(q^2-1)^{-2}$, the selected rung $k_H = 2$, and the one\". Old numbers paragraph: \"with two doublets above $M_{H_2}(q_0) \\approx 1691\\;\\mathrm{GeV}$ and one below, gives one-loop sin^2 theta_W 0.230992 (-0.0988%) and two-loop leading-log alpha_s 0.11540 (-2.20%) against PDG 2024; ... and $k_H = 2$ is itself selected, this threshold identification ...\"; old span wording \"the one-loop value spans 0.2247-0.2443\". Item 1 is reworded only in M_H2 (the triangle law is k_H-agnostic); the recorded narrative-Lean PASS is stale and needs re-review.",
    },
  ],
});
