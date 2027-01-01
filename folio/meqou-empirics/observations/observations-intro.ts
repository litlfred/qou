import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:observations-intro",
  meta: { position: "opening" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21951 (QOU.StandardModel.DESIBAOAlcockPaczynskiAndS8GrowthBridge; " +
        "witness desi-bao-ap-and-s8-growth.witness.json): 5/7 DESI DR1 BAO bins within 0.93 sigma " +
        "(chi2 = 2.881/8 dof), 86.2% of total chi2 = 20.897/12 isolated in LRG1/LRG2, r_d-free " +
        "Alcock-Paczynski F_AP = D_M/D_H, constant-q_0 optical-clock Reeb-clock lock |1 + w_0| < " +
        "7.08e-10 (2.44e8x sharper than DESI), and S_8 = 0.83153 (+0.26 sigma ACT DR6, -0.71 sigma " +
        "KiDS-Legacy, explicitly noting -2.6 sigma tension vs DES Y3 and KiDS-1000).",
    },
  ],
});
