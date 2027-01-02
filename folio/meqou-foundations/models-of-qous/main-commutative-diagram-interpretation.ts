import { remark } from "../../schema/builders";

export default remark({
  label: "rem:main-commutative-diagram-interpretation",
  title: "Reading the main commutative diagram edge-by-edge",
  interprets: "prop:main-commutative-diagram",
  uses: ["prop:main-commutative-diagram"],
  tags: ["commutative-diagram", "interpretation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 top-level root reduction to minimal 5-atom kernel (#22075): added strictly particle-free Vol 1 summary reducing N28, N47, and N18 to their exact 2 + 1 + 2 = 5 irreducible atoms (N28-A/B orientation and soldering scale, N47-A discrete spacing-estimator selector, N18-A/B scalar-flip independence and prime-link additivity) with constructive obstructions for every atom. Certified by 10 Lean theorems and 128/120/85-dps dual-engine witness (max_rel_err 1.49e-121, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
