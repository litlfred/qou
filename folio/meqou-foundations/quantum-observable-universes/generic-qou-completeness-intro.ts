import { introduction } from "../../schema/builders";

export default introduction({
  label: "prose:generic-qou-completeness-intro",
  title: "Why completeness is proved before specializing to the Standard Model",
  uses: [
    "def:quantum-observable-universe",
    "sec:vacuum-forces",
    "prop:quantum-observable-universe-exists",
    "prop:positive-trace-real-parameter",
    "thm:generic-qou-completeness",
    "rem:generic-qou-unwanted-terms-ledger",
    "rem:generic-qou-completeness-reader-guide",
  ],
  tags: [
    "completeness",
    "generic-qou",
    "operator-exhaustion",
    "unwanted-terms",
    "exposition",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Early dual-audience (math and physics) exposition establishing structural completeness, operator exhaustion, and the six unwanted terms for a generic QOU (d, r_V, r_W, N_g, N_H, q > 1) before any Standard Model specialization. Synthesizes merged Lean 4 formalizations across Pillars 1-12 and the General Tower.",
    },
  ],
});
