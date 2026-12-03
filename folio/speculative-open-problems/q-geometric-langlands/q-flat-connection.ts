import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-flat-connection",
  defines: ["q-flat-connection"],
  lean: { ref: "qou:QOU.QLanglands.flat_gauge", validation: "leanok" },
  title: "$q$-Flat connection",
  uses: ["def:q-local-system"],
  cites: ["vanderput-reversat2007"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body: "Rewritten along route 2 (owner ruling 2026-12-03, issue #11010). The earlier definition, total curvature (q−1)·HKR⁻¹(κ₀), rested on the hypothesis H²(S, G_m) ≅ ℤ, which fails for a curve over an algebraically closed field (Tsen).",
    },
  ],
  tags: ["geometric-langlands", "connection", "q-difference"],
});
