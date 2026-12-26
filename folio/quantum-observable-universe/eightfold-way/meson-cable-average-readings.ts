import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-cable-average-readings",
  title: "Cable and relabelling-average readings of the kaon-to-pion core",
  lean: { ref: "qou:QOU.EightfoldWay.MesonCableAverageReadings.cable_ratio_iff" },
  uses: ["rem:pion-offset-fusion-rules", "def:mass-identity"],
  tags: ["eightfold-way", "meson", "kaon-pion", "cabling", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers MesonCableAverageReadings. Inputs flagged: the cable chart R(X) = R_q R_qbar [h_X] and the half-sums h_pi = 3, h_K = 4 are a preregistered reading; the unit hypothesis on R_q [4]; averages use non-negative weights summing to 1. Sorry-free; commutative ring for item 1, Q for items 2-4." },
  ],
});
