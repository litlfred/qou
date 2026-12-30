import { remark } from "../../schema/builders";

export default remark({
  label: "rem:joined-strands-su5",
  title: "SU(5): what it means that two strands mix",
  tags: ["beyond-standard-model", "braiding", "force"],
  interprets: "prop:strands-joined",
  uses: ["prop:strands-joined", "meqou-foundations:prop:independent-strands-meet", "def:standard-model", "prop:sm-charge"],
  cites: ["georgi-glashow1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 17:46:32Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMN7C4zLocC4tKDAfGuzprPo) \"explain in beyond SM? how to rule for/against empirically?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\" The crossing and the full turn are in Lean; the relation of the letters in the ring (image of the crossing minus q) and the last paragraph are by hand. The two-term form of the ring relations was also checked by exact arithmetic for n = 5 at q = 3/2." },
  ],
});
