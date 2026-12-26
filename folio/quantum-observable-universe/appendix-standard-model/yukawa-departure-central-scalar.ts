import { remark } from "../../schema/builders";

export default remark({
  label: "rem:yukawa-departure-central-scalar",
  title: "The departure of a Yukawa vertex word from its classical section is a single ring element, h or q minus 1",
  lean: { ref: "qou:QOU.StandardModel.YukawaDeparture.yukawa_not_zero_divisor" },
  uses: ["prop:yukawa-sandwich-word-divisible-by-h"],
  tags: ["yukawa", "classical-limit", "connected-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers YukawaDeparture (bean qou-wlkl; both readings from PR #14160, neither chosen). Sorry-free, no measured value." },
  ],
});
