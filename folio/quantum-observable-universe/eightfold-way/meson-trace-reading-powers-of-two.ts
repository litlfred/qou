import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-trace-reading-powers-of-two",
  title: "Readings with power-of-two values at q = 1 are not the kaon-to-pion core",
  lean: { ref: "qou:QOU.EightfoldWay.MesonJonesTraceUnitRatio.trace_reading_ne_p34" },
  uses: ["prop:meson-label-embedding-readings", "def:mass-identity", "rem:meson-mass-splitting"],
  tags: ["eightfold-way", "meson", "kaon-pion", "jones-trace", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers MesonJonesTraceUnitRatio. Inputs flagged: the hypothesis that each reading takes the value plus or minus a power of 2 at q = 1 (the module checks the S3 and S4 character sums only, it does not prove it for every braid word); the (I, Y) branching assignments and the first-order octet operator are definitions. Sorry-free; Q for items 1-2 and 4, field of characteristic zero for item 3." },
  ],
});
