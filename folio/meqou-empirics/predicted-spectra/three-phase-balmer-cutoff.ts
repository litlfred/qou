import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:three-phase-balmer-cutoff",
  title: "[Conditional] Three-phase Gabriel's-horn Balmer cutoff",
  conjectureKind: "identification",
  uses: [
    "meqou-standard-model:thm:gabriels-horn-differential-redshift",
    "conj:tilting-module-rigidity",
  ],
  cites: ["matthee2024", "greene2024"],
  tags: [
    "jwst",
    "little-red-dots",
    "balmer-break",
    "gabriels-horn",
    "differential-redshift",
  ],
  meta: {
    tracking: ["qou-lr2s"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Conditional three-phase Gabriel's-horn Balmer-cutoff conjecture for JWST Little Red Dots, tracked by bean qou-lr2s (NO FITTING EXCEPT CAL-1/2/3; selected = none across Bring-Schwinger alpha_EM Forms A/B/C; zero fitted per-galaxy Delta q).",
    },
  ],
});
