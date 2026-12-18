import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:variational-einstein-yang-mills",
  title: "Einstein and Yang–Mills equations of the categorical action",
  tracking: ["qou-veym"],
  uses: ["def:categorical-action", "prop:variational-equations", "prop:palatini-trace-reversal", "prop:qou-canonical-action"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:variational-equations (owner standing rule 2026-12-11: partly broken → narrow + conjecture the rest). The Einstein item was a hypothesis inside the proposition; the Yang–Mills item was derived only formally, since ∧_q is not defined and a q ≠ 1 correction is open. Tracking bean qou-veym." },
    { kind: "note", date: "2026-12-01", body: "Two routes to the −½ (record: docs/audits/2026-12-01-einstein-half-two-routes.md). Palatini route: derived given N27 (gravity term = Palatini four-form) and N28 (tr(q·R_∫) is that four-form); Lean QOU/Gravity/PalatiniTraceReversal.lean (#10767), QOU/Gravity/PalatiniFrameVariation.lean (#10792). Bianchi route blocked on three premises the corpus does not supply: a definition of T_q (abstract field; docs/audits/2026-12-01-tq-conservation.md, #10783), a trace-moving (outer) symmetry (inner derivations leave c free; #10781 E1, #10783), and a categorical contracted Bianchi identity for R_∫ (conditional only; #10781 E2, QOU/Gravity/EinsteinBianchiHalf.lean). Owner card answers: \"Record (Rec.),Lean the variation,Register identification\"." },
  ],
  tags: ["variational", "yang-mills", "einstein"],
});
