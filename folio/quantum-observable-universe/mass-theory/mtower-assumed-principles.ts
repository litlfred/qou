import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-assumed-principles",
  title: "Assumed principles of the mass tower (relaxable)",
  interprets: "def:mass-tower-colour-fidelity",
  uses: ["def:mass-tower-colour-fidelity", "prop:mtower-radial-trace-log", "conj:mtower-verma-origin"],
  tags: ["mass-tower", "assumptions", "provisional"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "F9f (epic qou-mfx2). Owner, verbatim (~09:00Z 2026-12-01): \"relax ruligns w/ no derivation, or say that they can be...\"; owner-rulings row 2026-12-01 \"Rulings without derivation are relaxable; switch the scored vacuum form to S\". Text only: no mathematical statement changes; consistent with the abstract (all definitions provisional; owner-rulings row 2026-11-30 \"Merge as is; abstract WIP in bold, all definitions provisional\"). What relaxing each principle unlocks against the binding no-go (#10573) is front F17; any relaxation comes as an owner card." },
    { kind: "note", date: "2026-12-01", body: "Owner-rulings rows, item by item. (1) Per-level additivity A1: 2026-11-30 \"M_tower single-slot sum: use Σ f(R_k)\"; one-row colour tower and the measure τ(P_k): 2026-11-30 \"Derived mass tower adopted PROVISIONALLY for production\" (measure as a provisional principle) and the level-sum note on def:mass-tower-colour-fidelity (run law a theorem, one-row weighting the ruled choice). (2) Extensivity: 2026-11-30 \"Only a DERIVED carried form; no selection among forms by card or by binding\" (ruled principle (ii)). (3) Piece-locality: 2026-11-30 \"Apply f piece by piece\". (4) Cluster decomposition: 2026-12-01 \"Adopt cluster decomposition\". (5) P+: 2026-12-01 \"Adopt premise P+: the slot statistic is exclusion\". (6) Q_β unit: 2026-11-30 \"Binding unit for the provisional colour-fidelity row: Q_β(n)\". (7) Stretch principle: 2026-12-01 \"Stretch principle adopted\". (8) Fixed presentations: 2026-11-30 \"Fidelity chart: keep, flag presentation-dependent\". (9) Vacuum form: 2026-12-01 \"Vacuum form D = −S\" superseded by 2026-12-01 \"switch the scored vacuum form to S\"; backups D and F in docs/audits/2026-11-30-mtower-open-flags.md §Backups." },
  ],
});
