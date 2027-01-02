import { definition } from "../../schema/builders";

export default definition({
  label: "def:lp-confined",
  defines: ["lp-confined"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "The Lean statement follows def:lp-stable: it holds over any ordered commutative ring and names no basis." },
  ],
  lean: { ref: "qou:QOU.ParticleInteractions.LPConfined", validation: "not_checked" },
  title: "LP-confined element of $H_3(q)$",
  tags: [
    "lp-stability",
    "confinement",
    "sub-braid",
    "hecke-algebra",
  ],
  uses: ["def:lp-stable"],
});
