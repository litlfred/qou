import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-stage-weinberg-chiral-threshold-comparison",
  title:
    "Two-stage Left--Right chiral and hook-doublet threshold resolution of the minimal-SM $\\alpha_s(M_Z)$ desert offset and locked bottle-vs-beam free-neutron lifetime $\\tau_n^\\star$ discriminator",
  interprets: "thm:two-stage-weinberg-chiral-threshold-rg",
  uses: [
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "ident:two-stage-weinberg-chiral-threshold-rg",
    "meqou-standard-model:prop:magnetic-axial-joint-closure",
    "meqou-standard-model:conj:weinberg-angle-categorical",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
    "pati-salam1974",
    "senjanovic-mohapatra1975",
    "mohapatra-senjanovic1980",
    "sirlin1980",
    "hardy-towner2020",
    "yue-dewey-gilliam2013",
    "gonzalez-ucntau2021",
    "pdg2024",
    "chang-mohapatra-parida1984",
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
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored comparison witness (`computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selected = none`) for Wave-5 Phase 5C bean `qou-w5e5`: compares single-desert `N_H in {1, 2}` running against two-stage Left-Right braided parity `SU(2)_L x SU(2)_R x U(1)_{B-L}` + Type-B `N_H = 2` running across pre-existing derived QOU scales (`sin^2 theta_W(M_Z) = 0.231142` [-0.034%] at 1-loop, `0.232458` [+0.536%] at 2-loop leading-log, and `alpha_s(M_Z) = 0.11617` [-1.55%] at 2-loop leading-log vs single-desert `0.0761`), and records the locked zero-parameter bottle-vs-beam free-neutron lifetime discriminator `tau_n^*(q_0) = 882.65 s` inside `(878.4 s, 887.7 s)`.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner tap (Carl, 2026-12-26 21:41:59Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMLfpqu8mWkiRDD9891qEM2F), verbatim option \"Recompute with three stages\" on \"Fix the two-stage Weinberg blocks that run two Higgs doublets down to M_Z how?\"; consequence text: \"Run two doublets only above M_H₂ and one below; the headline sin²θ_W and α_s from that run get a new preregistered witness, and the numbers move.\" Preregistration computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md; producer weinberg_two_stage_chiral_threshold_probe.py --stages 3; witness computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json (key triplet_seesaw_three_stage_kH2); Lean QOU/StandardModel/TwoStageWeinbergThreeStageRG.lean (three_stage_coupling_triangle_shift_law, three_stage_triangle_two_doublets_above_MH2, three_stage_vs_two_stage_triangle_shift). M_H2 = M_Z(q0^2-1)^{-2} ≈ 1690.98 GeV is the SELECTED rung k_H = 2. The two-stage witness is kept as the k_H = 0 configuration (N_H = 2 down to M_Z). Old item 1: title \"Why the $(2,1)$-hook second doublet ($N_H = 2$) alone is a $1\\%$ perturbation ...\", body \"promoting the infrared Higgs sector from $N_H = 1$ to the two-channel $(2,1)$-hook doublet $N_H = 2$ ... contributes $-1320\\,t_{IR}$ ($\\approx -184$)\" (the two-stage witness gives -143.2 at the headline row). Old headline bullet: \"and $N_H = 2$ infrared $(2,1)$-hook Higgs doublets lands\"; old numbers (k_H = 0, N_H = 2 to M_Z): sin^2 theta_W 1L 0.231142 (-0.0336%), 2L 0.232458; alpha_s 1L 0.11106, 2L 0.11617 (-1.55%); doublet LR (k_R = 15, seesaw k12) sin^2 theta_W 1L 0.230859, alpha_s 2L 0.11247. New (three-stage, k_H = 2): 0.230992 (-0.0988%), 0.232296; 0.11034, 0.11540 (-2.20%); doublet LR 0.230708, 0.11175; Higgs triangle term -1320 t_mid = -122.76.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner tap (Carl, 2026-12-26 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\": k_H is a free named integer scanned over 1..k_R; the 1.691 TeV rung (k_H = 2) is only a display row. Preregistration Amendment 1 in computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md; producer --kH-scan; witness key data.three_stage_chiral_threshold_running.kH_scan.pairs.triplet_seesaw_three_stage_kH_scan (k_H = 1..14 at (k_R = 14, Lambda_EWB)): one-loop sin^2 theta_W(M_Z) 0.230087-0.231067, two-loop LL alpha_s(M_Z) 0.11081-0.11579; k_H = 14 is the one-doublet run, k_H = 0 the two-stage N_H = 2 run (code checks S1-S2). Old item-1 wording: \"contributes $-1320\\,t_{mid}$ (approx -122.8 at $(M_R^{(k=14)}, \\Lambda_{EWB})$, with $t_{mid} = \\ln(M_R/M_{H_2})/60\\pi$)\". Old headline-bullet wording: \"$M_{H_2}(q_0) = M_Z(q_0)(q_0^2-1)^{-2} \\approx 1691\\;\\mathrm{GeV}$ at the selected rung $k_H = 2$, lands one-loop sin^2 theta_W 0.230992 ...\"; old doublet-LR wording \"at $(k_R = 15, M_seesaw^{(k=12)})$ gives one-loop\". The k_H = 2 numbers stay as the display row.",
    },
  ],
});
