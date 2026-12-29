import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:time-as-dehn-twist",
  title: "One turn of time is a Dehn twist",
  tags: ["braid", "twist", "time", "dehn-twist", "diagram"],
  defines: ["dehn-twist"],
  uses: ["def:quantum-universe", "def:categorical-time"],
  foreshadows: ["thm:lantern-relation"],
  cites: ["joyal1993"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 2026-12-29 13:44:19Z, \"Picture and lantern theorem\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM2w5WNbBKnHtq6ye3PWufAj). Closed surfaces and the torus relation are out of scope. No axiom changes." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/time-as-dehn-twist-0.svg", blockIndex: 0, hash: "b4aa95e26235" },
  ],

});
