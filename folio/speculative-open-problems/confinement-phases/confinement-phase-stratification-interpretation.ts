import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:confinement-phase-stratification",
  label: "rem:confinement-phase-stratification-interpretation",
  renamedFrom: ["meqou-standard-model:rem:confinement-phase-stratification-interpretation"],
  title: "Topology of the confinement locus $\\Omega(P)$",
  tags: ["confinement", "phase", "topology", "connected-components"],
  uses: ["prop:confinement-phase-stratification", "meqou-standard-model:prop:confinement-sdp"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "The second paragraph, a count of 49 premises of the model, had no connection with the confinement locus and did not move here (bean qou-tl64). Its record is the audit named in the note below." },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 complete 49/49 F1-F49 master closure certificate (#22074): added exact kernel-checked Fin 49 partition (8 retired + 1 unassigned F17 + 19 algebraically exhausted w/ isolated premise + 21 open/fit/external/split = 49, 0 omissions, 0 fake retirements) plus F17 M-tower pair-count no-go, Volume-II F6 SU(2)_R doublet minimality, F19 Pati-Salam geometric-mean conflict, and F38 4-bond Cauchy-Schwarz variance minimality. Backed by QOU.StandardModel.F17AndCompleteF1ToF49MasterClosureCertificateBridge and 160/150/120-dps dual-engine witness (max_rel_err 6.57e-150).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
