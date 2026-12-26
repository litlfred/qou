import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:second-doublet-odd-direction",
  title: "The mirror-odd scalar h·1 is a neutral direction, but the Nakayama twist does not supply a second doublet",
  lean: { ref: "qou:QOU.StandardModel.SecondDoubletOddDirection.odd_counit_mirror" },
  uses: ["def:higgs-bidoublet-vacuum"],
  cites: ["furey-hughes2022"],
  tags: ["higgs", "second-doublet", "bar-involution", "nakayama-twist"],
  proofs: ["prf:second-doublet-odd-direction"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers SecondDoubletOddDirection (preregistered tests D1–D3 in docs/audits/2026-12-13-higgs-braided-properties.md). Rank-2 model over a commutative ring, division-free. Sorry-free, no measured value." },
  ],
});
