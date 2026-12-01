import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-roles-as-states",
  title: "Which state each role of the mass tower uses",
  interprets: "prop:mass-states-classification",
  uses: ["prop:mass-states-classification", "def:mass-tower-su-q2-valued", "def:mass-tower-colour-fidelity"],
  tags: ["mass-tower", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "F12l (epic qou-mfx2). Rulings used, none new: convention D for mass and binding (2026-08-15); Molien colour weight (2026-09-05, re-affirmed 2026-09-08; bean qou-oots) extended to the slot by the owner on 2026-12-01 (\"Extend Molien to the slot (Recommended)\"; bean qou-uptl closed); vacuum form S. Koide: owner 2026-12-01 \"stay Conditional\"; F3c holds the Koide and Schur–Weyl reading." },
  ],
});
