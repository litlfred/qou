import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:diagonal-plus-skew-hermitian-determinant-phase",
  title: "The determinant of a real diagonal plus skew-Hermitian three by three texture is real exactly when the loop product of its couplings is real, so nearest-neighbour textures have real positive determinant",
  lean: { ref: "qou:QOU.StandardModel.StrongCPAndEtaPrimeAnomalyBridge.bring_skew_hermitian_det_exact" },
  uses: ["ident:strong-cp-nearest-neighbor-su3-coupling"],
  tags: ["strong-cp", "mass-matrix", "determinant", "nearest-neighbour"],
  proofs: ["prf:diagonal-plus-skew-hermitian-determinant-phase"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster L part 1). Covers StrongCPAndEtaPrimeAnomalyBridge. Complex numbers as pairs over any commutative ring; strictly ordered for positivity. Sorry-free, no measured value." },
  ],
});
