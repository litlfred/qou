import { proof } from "../../schema/builders";

export default proof({
  label: "prf:klein-and-bring-elliptic-quotient-j-invariants",
  title: "Proof of thm:klein-and-bring-elliptic-quotient-j-invariants",
  proves: "thm:klein-and-bring-elliptic-quotient-j-invariants",
  tags: ["klein-quartic", "brings-surface", "elliptic-curves", "j-invariant"],
  lean: { ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.klein_and_bring_elliptic_quotients_negative_rational_j", validation: "leanok" },
  uses: ["thm:klein-and-bring-elliptic-quotient-j-invariants"],
});
