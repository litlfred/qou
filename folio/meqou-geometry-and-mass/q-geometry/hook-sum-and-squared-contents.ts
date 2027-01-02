import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hook-sum-and-squared-contents",
  title: "Hook lengths and squared contents are positively correlated",
  lean: { ref: "qou:QOU.PlancherelFirstMoment.sum_hook_content" },
  proofs: ["prf:hook-sum-and-squared-contents"],
  uses: ["prop:content-sums-over-partitions"],
  cites: ["schachinger2023"],
  tags: ["young-diagrams", "plancherel-measure", "hook-length", "contents"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 3). Lean (HeckeTemperleyLieb/PlancherelFirstMoment): sum_hook_content is the formula, multiplied by 6, and momentSum_pos is the sign; moment_recurrence is the recurrence. Lean uses alternating functions of N positions in place of symmetric functions. BraidKnotOctonion/FirstOddMomentPositive.lean (m1_pos) states the covariance in the encoding of the heat kernel on Young diagrams. A script compared both sides for 3 <= n <= 14 and the sign for m < 200." },
  ],
});
