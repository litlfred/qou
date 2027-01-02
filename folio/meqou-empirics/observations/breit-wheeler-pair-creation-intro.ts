import { prose } from "../../schema/builders";

export default prose({
  label: "sec:breit-wheeler-pair-creation-intro",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner, 2026-12-07: \"Fix all issues and keep trying to close gaps.\" Added the proved equal-amplitude statement: the coefficient of the positron's word in the mirror basis equals the electron's, phi01 psi0 + phi1 psi01 (Kazhdan-Lusztig unitriangularity; Lean `breitWheelerProduct_mirror_ce`).", see: "docs/audits/2026-12-07-breit-wheeler-positron-amplitude.md" },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21957 (QOU.StandardModel.EulerHeisenbergVacuumBirefringenceAndSchwingerBridge; " +
        "witness euler-heisenberg-birefringence-and-schwinger.witness.json): exact 7:4 vacuum " +
        "magnetic birefringence (PVLAS +0.56 sigma), 973/10125 gamma-gamma -> gamma-gamma (ATLAS " +
        "Pb-Pb +0.77 sigma), IXPE magnetar 4U 0142+61 B/B_cr = 2.945, and 4D A_4* Planck " +
        "suppression 10^-45 to 10^-85 below Euler-Heisenberg; F26 (G_N) remains explicitly open.",
    },
  ],
});
