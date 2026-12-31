import { remark } from "../../schema/builders";

export default remark({
  label: "rem:archimedean-macroscopic-washout",
  title:
    "Archimedean macroscopic wash-out: why bounded observers see continuous Gaussian bell curves on a discrete aether",
  interprets: "meqou-standard-model:prop:centered-hecke-variance-positive",
  uses: ["meqou-foundations:prop:q-gaussian-obstruction-at-q0"],
  cites: ["bozejko-speicher1991", "marsh2006"],
  tags: [
    "archimedean-realization",
    "q-clt",
    "q-gaussian",
    "macroscopic-limit",
    "operational-entropy",
    "reeb-flow",
    "issue-649",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QCltMarkovSecondMoment; classical CLT open" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QCltMarkovSecondMoment.tau_S_sq`) | (`QCltCut.q_eq_one_of_fourth_limit`)" },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "**Rewritten: the q-Gaussian reading is refuted for $q \\neq 1$.** The fluctuation limit under $\\mathrm{tr}_M$ is classical (exact fourth-moment probe, `docs/audits/2026-11-27-qclt-fourth-moment-classical.md`; `QCltCut.q_eq_one_of_fourth_limit`). Second moment proved (`QCltMarkovSecondMoment.tau_S_sq`); the classical CLT for $\\mathrm{tr}_M$ is open (bean `qou-e1uf`), as is the error-controlled averaging theorem. The normalisation is also corrected: $n^{-1}$ is the law-of-large-numbers scale, $n^{-1/2}$ the CLT scale. The Tsallis q-Gaussian (`marsh2006`) is separated from the Bożejko–Speicher operator q-Gaussian. Refs #10321.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #21995 (QOU.StandardModel.BCSSuperconductivityAndBECCoherenceBridge; " +
        "witness bcs-superconductivity-and-bec-coherence.witness.json): universal BCS ratios " +
        "2 Delta_0/(k_B T_c) = 3.528 and Delta C/C_n = 1.426, London fluxoid h/(2e), and ideal " +
        "3D BEC critical threshold n lambda_T^3 = zeta(3/2).",
    },
  ],
});
