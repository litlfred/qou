import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-braids-modulo-full-twists",
  title: "Three-strand braids modulo the square of the full twist",
  lean: { ref: "qou:QOU.Mass.BorromeanWordForcing.kernelIsDeltaFour" },
  proofs: ["prf:three-strand-braids-modulo-full-twists"],
  uses: ["def:braid-group"],
  cites: ["kassel2008"],
  tags: ["braid-group", "modular-group", "conjugacy"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 1). Lean, sorry-free: `kernelIsDeltaFour` (module BraidThreeSL2ZKernel) for the kernel and `isConj_of_burauNeg_isConj' ` for (b); `burauNeg_surjective`, `burauNeg_delta_four` and `exponentSum_delta_four` are in BorromeanWordForcing. The Lean proof uses a normal form with an optional block at each end instead of conjugation." },
  ],
});
