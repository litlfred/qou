import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weinberg-period-candidates",
  title: "The genus, fibre-dressed and quantum-genus Weinberg periods differ only at order h², by an exact one-loop shift",
  lean: { ref: "qou:QOU.StandardModel.WeinbergPeriodFamilyReduction.gqw_shift_genus_to_fibre" },
  uses: ["prop:btest-weinberg-unification-scale-free"],
  tags: ["electroweak", "weinberg-angle", "unification-period", "bar-involution"],
  proofs: ["prf:weinberg-period-candidates"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeinbergPeriodFamilyReduction (beans qou-mr0u, qou-d69e). Owner ruling 2026-12-10 keeps the sin²θ_W row open and selects no candidate; this block selects none. Commutative ring with q a unit; the order statement is over an ordered field. Sorry-free, no measured value." },
  ],
});
