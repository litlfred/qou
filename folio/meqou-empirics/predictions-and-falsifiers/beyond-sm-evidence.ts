import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beyond-standard-model-evidence",
  title: "Evidence on the rows beyond the Standard Model",
  tags: ["comparison", "left-right"],
  interprets: "meqou-standard-model:rem:beyond-standard-model",
  uses: ["meqou-standard-model:rem:beyond-standard-model", "rem:w-r-searches", "meqou-annexes:rem:left-right-one-coupling-comparison", "prose:proton-decay-and-rare-fcnc-falsifiers"],
  cites: ["pdg2024"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 16:48:11Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLj4A68CqEfMem7EtZi5WiC), option \"Both, and tidy N and F\": evidence table for the rows of rem:beyond-standard-model. No new number: each is taken from the linked block." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21905 (QOU.StandardModel.SU7DarkDMDirectDetectionAndSIDMBridge; witness computations/standard_model/su7-dark-dm-direct-detection-and-sidm-audit.witness.json): SVZ f_N = 0.2921, exact solar 8B neutrino-fog overlap (Xe 5.685 GeV / Ar 6.360 GeV), 40-70x light-target discovery window, and 6,400x-4.7e7x Bullet-Cluster SIDM clearance (honestly noting bare states are too collisionless for dwarf-galaxy cores without a light dark mediator)." },
  ],
});
