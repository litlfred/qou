import { proof } from "../../schema/builders";

// Was prf:hook-weight-derivation-sketch. The block it argued for is now the conjecture
// conj:hook-weight-derivation (owner, #8526, 2026-11-21; bean qou-tm3c), so the
// argument is recorded as an interpretive sketch, not a proof (AGENTS.md §3b).
export default proof({
  label: "prf:hook-weight-derivation-sketch",
  renamedFrom: ["rem:hook-weight-derivation-sketch"],
  sketch: true,
  of: "conj:hook-weight-derivation",
  title: "Hook-weight conjecture",
  uses: ["conj:hook-weight-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It relies on `conj:shell-transition-knot`; in addition the beta_4 scale is not derived." },
  ],
});
