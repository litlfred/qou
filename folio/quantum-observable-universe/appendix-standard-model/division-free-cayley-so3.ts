import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:division-free-cayley-so3",
  title: "The Cayley transform of a real skew three-by-three matrix, cleared of denominators, is an orthogonal matrix of determinant one times its scale",
  lean: { ref: "qou:QOU.StandardModel.F9F10SkewCayleyCKMAndBringA4PMNSAttack.f9_real_3x3_cayley_orthogonality_and_det_one" },
  uses: ["thm:nearest-neighbor-complex-cayley-su3"],
  tags: ["cayley-transform", "orthogonal-group", "ckm", "division-free"],
  proofs: ["prf:division-free-cayley-so3"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers F9F10SkewCayleyCKMAndBringA4PMNSAttack (only its real Cayley statement; the complex tridiagonal case is thm:nearest-neighbor-complex-cayley-su3). Strictly ordered commutative ring; only D >= 1 uses the order. Sorry-free, no measured value." },
  ],
});
