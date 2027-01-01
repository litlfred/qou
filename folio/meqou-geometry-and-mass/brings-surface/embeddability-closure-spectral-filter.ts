import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:embeddability-closure",
  label: "rem:embeddability-closure-spectral-filter",
  title: "Genus behaviour of the generation moves and the genus-$4$ spectral filter",
  tags: [
    "embeddability",
    "genus",
    "torus-knot",
    "generation",
    "descent",
    "localized-knot",
    "spectral-filter",
  ],
  uses: ["thm:embeddability-closure", "meqou-foundations:def:localized-knot"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The former hypothesis, that every knot of genus at most 4 admits a localized knot structure, holds for every knot by the definition; the genus bound is stated as its own condition. Owner card tap 18:02:25Z 2026-12-22, option \"Prove it in the remark\"; bean qou-kz9i." },
  ],
  cites: ["scharlemann-thompson1989"],
});
