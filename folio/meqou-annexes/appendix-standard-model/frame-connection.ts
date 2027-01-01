import { definition } from "../../schema/builders";

export default definition({
  label: "def:frame-connection",
  title: "The connection of the frame",
  defines: ["frame-connection"],
  tags: ["gravity", "connection", "frame"],
  cites: ["heckenberger-schmudgen1997", "bhowmick-mukhopadhyay2019"],
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-foundations:prop:einstein-equation-frame-variation"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". Existence and uniqueness are the statements recorded with row N28, now in rem:frame-soldering-details." },
  ],
});
