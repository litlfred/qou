import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:second-doublet-mirror-odd-direction",
  title: "In the rank two Frobenius model the direction h times the unit is neutral with mirror odd counit, but the Nakayama twist preserves a paired reality condition only on the unit circle",
  lean: { ref: "qou:QOU.StandardModel.SecondDoubletOddDirection.paired_preserved_iff" },
  uses: ["prop:higgs-frobenius-nakayama"],
  tags: ["second-doublet", "frobenius", "nakayama", "mirror"],
  proofs: ["prf:second-doublet-mirror-odd-direction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers SecondDoubletOddDirection. Any commutative ring; a domain for the paired criterion. Sorry-free, no measured value." },
  ],
});
