import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-three-hook-idempotent",
  title: "In any algebra with the three-strand Hecke relations, the fraction-free hook element is central, kills the symmetriser and antisymmetriser, and squares to a scalar multiple of itself",
  lean: { ref: "qou:QOU.StandardModel.Sm36HookIdempotent.hook_sq" },
  uses: ["prop:hecke-braid-three-faithful"],
  tags: ["hecke-algebra", "idempotent", "young-symmetriser"],
  proofs: ["prf:hecke-three-hook-idempotent"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers Sm36HookIdempotent (SM-36 rows 28-29, issue 14066). Commutative ring S with qi q = 1, any S-algebra. Nonvanishing of the hook element is not proved. Sorry-free, no measured value." },
  ],
});
