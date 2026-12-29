import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lantern-relation",
  title: "The lantern relation: many strands turn as singles and pairs",
  tags: ["category-theory", "braid", "twist", "time", "dehn-twist", "pre-transcription"],
  lean: {
    ref: "qou:CategoryTheory.LanternRelation.lantern_statement",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe", "def:categorical-time"],
  proofs: ["prf:lantern-relation"],
  cites: ["margalit2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 2026-12-29 13:44:19Z, \"Picture and lantern theorem\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM2w5WNbBKnHtq6ye3PWufAj). Lean: lantern_three, lantern_three_behind, lantern_many, twist_many. The order of factors was also checked in the braid groups on 3 to 6 strands through their faithful action on free groups; there, pairing either order with the other way of carrying Z fails." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/lantern-relation-0.svg", blockIndex: 0, hash: "45bd45cc512e" },
  ],

});
