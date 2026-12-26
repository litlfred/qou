import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kuperberg-web-face-count",
  title: "Face counting for $A_2$ webs: a closed planar web has a reducible face",
  lean: {
    ref: "qou:QOU.EightfoldWay.KuperbergWebFaceCount.closed_planar_bipartite_web_has_reducible_face",
  },
  uses: ["thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge"],
  cites: ["kuperberg1996"],
  tags: ["eightfold-way", "color-algebra", "kuperberg-spiders"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers KuperbergWebFaceCount. Euler's formula (sphere, torus, disk) is a hypothesis of each statement; no planar embedding is formalised; the statements are arithmetic in the counts. Sorry-free; ℕ and ℤ." },
  ],
});
