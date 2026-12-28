import { proof } from "../../schema/builders";

// Was prf:hecke-mass-trace. The block it argued for is now the conjecture
// conj:hecke-mass-trace (owner ruling 2026-11-20, bean qou-tm3c), so the
// argument is recorded as an interpretive sketch, not a proof (AGENTS.md §3b).
export default proof({
  label: "prf:hecke-mass-trace-sketch",
  renamedFrom: ["rem:hecke-mass-trace-sketch"],
  sketch: true,
  of: "conj:hecke-mass-trace",
  title: "Hecke mass trace conjecture",
  uses: ["prop:quantum-schur-weyl-duality", "conj:hecke-mass-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "With the single-level mass the trace itself, no norm enters the statement, so the assumed Step 4 is gone. What is still assumed: that the mass, the integral of the mass integrand, equals its categorical trace." },
    { kind: "status", date: "2026-12-18", body: "Missing step (bean qou-skf0 triage, 2026-12-18): Step 4, that the norm is preserved by tau, is assumed and not shown." },
  ],
});
